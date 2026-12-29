{
  parts,
  pkgs,
  lib,
  inputs,
  ...
}:
let
  python = pkgs.python3.withPackages (ps: [ ps.websocket-client ]);

  drive = pkgs.writeShellScriptBin "ownsecret-drive" ''
    exec ${python}/bin/python3 ${./browser}/drive.py "$@"
  '';

  certificate =
    pkgs.runCommand "ownsecret-browser-certificate" { nativeBuildInputs = [ pkgs.openssl ]; }
      ''
        mkdir -p "$out"
        openssl req -x509 -newkey rsa:2048 -nodes -days 3650 \
          -keyout "$out/key.pem" -out "$out/cert.pem" \
          -subj /CN=localhost -addext subjectAltName=DNS:localhost
      '';

  port = 8449;

  # A browser keeps nothing it got under a certificate it cannot check, so what
  # is about a kept page goes without one.
  plainPort = 8450;

  chromium = lib.concatStringsSep " " [
    "${pkgs.chromium}/bin/chromium --headless=new --no-sandbox"
    "--enable-unsafe-swiftshader --ignore-certificate-errors"
    "--window-size=480,900"
  ];
in
{
  name = "ownsecret-browser";

  nodes.machine =
    { ... }:
    {
      imports = [ inputs.self.nixosModules.default ];

      services.ownsecret = {
        enable = true;
        registration.mode = "open";
        page = "/var/lib/ownsecret-page";
      };

      systemd.services.ownsecret-page = {
        wantedBy = [ "ownsecret.service" ];
        before = [ "ownsecret.service" ];
        serviceConfig.Type = "oneshot";
        script = ''
          cp -r --no-preserve=mode --preserve=timestamps ${parts.ownsecret-web} /var/lib/ownsecret-page
        '';
      };

      services.nginx = {
        enable = true;
        # One file comes so slowly that the network can change meanwhile. The server is what is slow, since
        # what a browser has in its own buffers is not cut off.
        appendHttpConfig = ''
          map "$http_x_slowly $uri" $at_most {
            default 0;
            "~^(\S+) .*/\1$" 200;
          }
        '';
        virtualHosts.localhost = {
          onlySSL = true;
          sslCertificate = "${certificate}/cert.pem";
          sslCertificateKey = "${certificate}/key.pem";
          listen = [
            {
              addr = "127.0.0.1";
              port = plainPort;
            }
            {
              addr = "127.0.0.1";
              inherit port;
              ssl = true;
            }
            {
              addr = "[::1]";
              inherit port;
              ssl = true;
            }
          ];
          # nginx has no say in how fast a server behind it sends, so it gives out such a file itself.
          locations."@slowly" = {
            root = "/var/lib/ownsecret-page";
            extraConfig = "limit_rate $at_most;";
          };
          locations."/".extraConfig = ''
            error_page 418 = @slowly;
            if ($at_most) { return 418; }
            grpc_pass grpc://127.0.0.1:8443;
            grpc_read_timeout 1h;
            grpc_send_timeout 1h;
            client_max_body_size 16m;
            grpc_set_header X-Forwarded-For $http_x_comes_from;
            grpc_set_header Content-Length $content_length;
          '';
        };
      };

      environment.systemPackages = [ drive ];

      # An address that arrives while the first page loads cuts off what it fetches. That has a check of
      # its own, `outlives`, and is to happen in no other.
      networking.useDHCP = false;

      virtualisation.memorySize = 4096;
      virtualisation.cores = 2;
    };

  testScript = ''
    import re

    https = "https://localhost:${toString port}"
    plain = "http://localhost:${toString plainPort}"

    def driving(browser, scenario, *rest, at=https):
        return machine.execute(
            f"HOME=/tmp ownsecret-drive {scenario} {browser} {at} {' '.join(rest)} 2>&1",
            timeout=900,
        )[1]

    def browsing(debugging, scenario, *rest, at=https):
        machine.succeed(
            f"systemd-run --unit=browser-{debugging} --setenv=HOME=/tmp ${chromium} "
            f"--user-data-dir=/tmp/browser-{debugging} --remote-debugging-port={debugging} about:blank"
        )
        machine.wait_for_open_port(debugging)
        said = driving(debugging, scenario, *rest, at=at)
        if f"{scenario}: held" not in said:
            browser = machine.execute(f"journalctl -u browser-{debugging} --no-pager")[1]
            raise AssertionError(f"{scenario}\n{browser[-4000:]}\n{said}")
        machine.succeed(f"systemctl stop browser-{debugging}")
        return said

    machine.wait_for_unit("ownsecret.service")
    machine.wait_for_unit("nginx.service")
    machine.wait_for_open_port(${toString port})

    browsing(9222, "refuses", "refused@example.org")
    kept = browsing(9223, "keeps", "kept@example.org")
    phrase = re.search(r"phrase: (.+)", kept)
    assert phrase is not None, kept
    browsing(9224, "recovers", phrase.group(1))
    browsing(9225, "returns", "returned@example.org")
    browsing(9230, "writes", "written@example.org")

    def linked(made):
        link = re.search(r"link: (\S+)", made)
        assert link is not None, made
        return link.group(1)

    link = linked(browsing(9226, "links", "linked@example.org"))
    browsing(9227, "opens", link)
    browsing(9228, "pastes", link)

    deploy = "${pkgs.runtimeShell} ${./browser}/deploy.sh /var/lib/ownsecret-page"
    browsing(9229, "renews", deploy, at=plain)

    for turn, file in enumerate(["start.js", "main.dart.wasm"], 1):
        browsing(9230 + turn, "outlives", file, "ip", "address", "add", f"192.0.2.{turn}/32", "dev", "eth1")
  '';
}
