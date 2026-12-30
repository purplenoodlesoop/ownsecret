{
  parts,
  pkgs,
  lib,
  inputs,
  ...
}:
let
  request = name: body: pkgs.writeText "ownsecret-${name}.json" (builtins.toJSON body);

  address = "someone@example.org";

  checkAddress = request "check-address" { email = address; };

  farPastAPersonsPace = 60;

  atOnce = 32;

  signer = pkgs.writeScriptBin "ownsecret-sign" ''
    #!${pkgs.python3.withPackages (ps: [ ps.cryptography ])}/bin/python3
    import base64, json, os, struct, subprocess, sys, time
    from cryptography.hazmat.primitives.asymmetric.ed25519 import Ed25519PrivateKey
    from cryptography.hazmat.primitives.asymmetric.mldsa import MLDSA65PrivateKey
    from cryptography.hazmat.primitives.asymmetric.mlkem import MLKEM768PrivateKey

    held = "/tmp/ownsecret-device.key"
    sealed = base64.b64decode("c2VhbGVk")
    address = "${address}"

    def key():
        if not os.path.exists(held):
            with open(held, "wb") as file:
                file.write(Ed25519PrivateKey.generate().private_bytes_raw())
        with open(held, "rb") as file:
            return Ed25519PrivateKey.from_private_bytes(file.read())

    def behind_length(part):
        return struct.pack(">Q", len(part)) + part

    def tagged(tag, parts):
        return b"".join(behind_length(part) for part in [tag] + parts)

    # The keys of both kinds that an account is made with. A signature is another
    # each time, so the one that is made stays.
    sealing = b"\x09" * 32 + (
        MLKEM768PrivateKey.from_seed_bytes(b"\x01" * 64).public_key().public_bytes_raw()
    )
    phrase = Ed25519PrivateKey.from_private_bytes(b"\x02" * 32)
    lattice = MLDSA65PrivateKey.from_seed_bytes(b"\x03" * 32)
    identity = (
        phrase.public_key().public_bytes_raw() + lattice.public_key().public_bytes_raw()
    )

    def account_key_proof():
        kept = "/tmp/ownsecret-account-key.proof"
        if not os.path.exists(kept):
            signed = tagged(b"ownsecret/v2/account-key-proof", [identity, sealing])
            with open(kept, "wb") as file:
                file.write(phrase.sign(signed) + lattice.sign(signed))
        with open(kept, "rb") as file:
            return file.read()

    def text(value):
        return base64.b64encode(value).decode()

    def field(number, wire, payload):
        return varint((number << 3) | wire) + payload

    def varint(value):
        out = b""
        while True:
            byte = value & 0x7F
            value >>= 7
            out += bytes([byte | (0x80 if value else 0)])
            if not value:
                return out

    def delimited(number, payload):
        return field(number, 2, varint(len(payload)) + payload)

    def server_name(where):
        kept = "/tmp/ownsecret-name-" + where.replace(":", "-")
        if os.path.exists(kept):
            with open(kept, "rb") as file:
                return file.read()
        said = subprocess.run(
            [
                "${pkgs.grpcurl}/bin/grpcurl", "-plaintext",
                "-import-path", "${parts.contract}",
                "-proto", "ownsecret/v1/server.proto",
                "-d", "{}", where, "ownsecret.v1.Server/ServerName",
            ],
            capture_output=True, text=True, check=True,
        ).stdout
        name = base64.b64decode(json.loads(said)["name"])
        with open(kept, "wb") as file:
            file.write(name)
        return name

    def sign_up_json(public):
        return {
            "idempotency_key": "a-sign-up",
            "email": address,
            "identity": {"signing_key": text(identity), "sealing_key": text(sealing)},
            "recovery_sealed_key_material": "c2VhbGVk",
            "device": {
                "name": "the machine",
                "public_key": text(sealing),
                "signing_key": text(public),
            },
            "account_key": text(sealing),
            "account_key_proof": text(account_key_proof()),
        }

    def sign_up_bytes(public):
        return (
            delimited(1, b"a-sign-up")
            + delimited(2, address.encode())
            + delimited(3, delimited(1, identity) + delimited(2, sealing))
            + delimited(4, sealed)
            + delimited(
                5,
                delimited(1, b"the machine")
                + delimited(2, sealing)
                + delimited(3, public),
            )
            + delimited(6, sealing)
            + delimited(7, account_key_proof())
        )

    def proof(method, where, body):
        secret = key()
        public = secret.public_key().public_bytes_raw()
        name = server_name(where)
        made_at = int(time.time() * 1000)
        nonce = os.urandom(16)
        signed = tagged(
            b"ownsecret/v1/call-proof",
            [name, method.encode(), struct.pack(">q", made_at), nonce, body],
        )
        message = (
            delimited(1, public)
            + delimited(2, method.encode())
            + field(3, 0, varint(made_at))
            + delimited(4, nonce)
            + delimited(5, secret.sign(signed))
            + delimited(6, name)
        )
        return base64.b64encode(message).decode()

    if sys.argv[1] == "key":
        print(base64.b64encode(key().public_key().public_bytes_raw()).decode())
    elif sys.argv[1] == "sign-up":
        print(json.dumps(sign_up_json(key().public_key().public_bytes_raw())))
    else:
        where = sys.argv[3] if len(sys.argv) > 3 else "127.0.0.1:8443"
        body = (
            sign_up_bytes(key().public_key().public_bytes_raw())
            if sys.argv[2].endswith("/CreateAccount")
            else b""
        )
        print(proof(sys.argv[2], where, body))
  '';

  web = pkgs.writeScriptBin "ownsecret-web" ''
    #!${pkgs.python3}/bin/python3
    import http.client, json, subprocess, sys

    where, kind = sys.argv[1], sys.argv[2]

    def varint(value):
        out = b""
        while True:
            byte = value & 0x7F
            value >>= 7
            out += bytes([byte | (0x80 if value else 0)])
            if not value:
                return out

    def framed(payload):
        return b"\x00" + len(payload).to_bytes(4, "big") + payload

    headers = {
        "content-type": "application/grpc-web+proto",
        "x-grpc-web": "1",
    }
    if kind == "check":
        path = "/ownsecret.v1.Accounts/CheckAddress"
        email = sys.argv[3].encode()
        body = framed(b"\x0a" + varint(len(email)) + email)
    else:
        path = "/ownsecret.v1.Sync/Watch"
        body = framed(b"")
        headers["ownsecret-device-proof-bin"] = subprocess.run(
            ["${signer}/bin/ownsecret-sign", "proof", path, where],
            capture_output=True, text=True, check=True,
        ).stdout.strip()

    host, port = where.split(":")
    connection = http.client.HTTPConnection(host, int(port), timeout=60)
    connection.request("POST", path, body=body, headers=headers)
    response = connection.getresponse()

    def exact(size):
        held = b""
        while len(held) < size:
            chunk = response.read(size - len(held))
            if not chunk:
                return None
            held += chunk
        return held

    said = {
        "http": response.status,
        "type": response.getheader("content-type"),
        "messages": 0,
    }
    for name in ("grpc-status", "grpc-message"):
        if response.getheader(name) is not None:
            said[name] = response.getheader(name)
    while True:
        head = exact(5)
        if head is None:
            break
        payload = exact(int.from_bytes(head[1:5], "big"))
        if head[0] & 0x80:
            for line in payload.decode().split("\r\n"):
                if ":" in line:
                    name, value = line.split(":", 1)
                    said[name.lower()] = value.strip()
            break
        said["messages"] += 1
        if kind == "watch":
            break
    print(json.dumps(said))
  '';

  asker = pkgs.writeShellScriptBin "ownsecret-ask" ''
    where="$1"
    email="$2"
    shift 2
    exec ${pkgs.grpcurl}/bin/grpcurl -plaintext "$@" \
      -import-path ${parts.contract} -proto ownsecret/v1/account.proto \
      -d "{\"email\":\"$email\"}" "$where" ownsecret.v1.Accounts/CheckAddress
  '';

  watchingAt =
    where:
    pkgs.writeShellScript "ownsecret-watch" ''
      ${pkgs.grpcurl}/bin/grpcurl -plaintext \
        -H "ownsecret-device-proof-bin: $(${signer}/bin/ownsecret-sign proof /ownsecret.v1.Sync/Watch ${where})" \
        -import-path ${parts.contract} -proto ownsecret/v1/sync.proto \
        -d '{}' ${where} ownsecret.v1.Sync/Watch
    '';

  watching = watchingAt "127.0.0.1:8443";

  watchingProxied = watchingAt "127.0.0.1:8446";

  # Counts the heartbeats of a stream beside what else is tested, and tells of them once the time is over.
  counting =
    name: seconds: watching:
    pkgs.writeShellScript "ownsecret-count-${name}" ''
      export PATH=${
        lib.makeBinPath [
          pkgs.coreutils
          pkgs.gnugrep
        ]
      }
      timeout ${toString seconds} ${watching} > /tmp/${name}.out 2>&1
      grep -c heartbeat /tmp/${name}.out > /tmp/${name}.counted
      mv /tmp/${name}.counted /tmp/${name}.beats
    '';

  crowding = pkgs.writeShellScript "ownsecret-crowd" ''
    for n in $(${pkgs.coreutils}/bin/seq 1 ${toString atOnce}); do
      ${watchingAt "127.0.0.1:8447"} > /tmp/held-$n.out 2>&1 &
      ${pkgs.coreutils}/bin/sleep 0.5
    done
    wait
  '';

  server = "${parts.ownsecret-server}/bin/ownsecret-server";

  serving = unit: port: told: ''
    systemd-run --unit=${unit} ${server} serve \
      --port ${toString port} --database /tmp/${unit}.db --open-registration ${told}
  '';

  callAt = where: method: body: ''
    ${pkgs.grpcurl}/bin/grpcurl -plaintext \
      -H "ownsecret-device-proof-bin: $(${signer}/bin/ownsecret-sign proof /ownsecret.v1.Accounts/${method} ${where})" \
      -import-path ${parts.contract} -proto ownsecret/v1/account.proto \
      -d @ ${where} ownsecret.v1.Accounts/${method} < ${body}
  '';

  call = callAt "127.0.0.1:8443";

in
{
  name = "ownsecret-server";

  nodes.machine =
    { ... }:
    {
      imports = [ inputs.self.nixosModules.default ];

      environment.systemPackages = [
        signer
        asker
        web
        pkgs.curl
      ];

      services.ownsecret = {
        enable = true;
        registration.mode = "open";
        trustedProxies = [ "192.0.2.0/24" ];
      };

      services.nginx = {
        enable = true;
        virtualHosts."vault.example.org" = {
          listen = [
            {
              addr = "0.0.0.0";
              port = 8446;
            }
          ];
          extraConfig = "http2 on;";
          locations."/".extraConfig = ''
            grpc_pass grpc://127.0.0.1:8443;
            grpc_read_timeout 1h;
            grpc_send_timeout 1h;
            client_max_body_size 16m;
            grpc_set_header X-Forwarded-For $remote_addr;
            grpc_set_header Content-Length $content_length;
          '';
        };
      };

      networking.firewall.allowedTCPPorts = [
        8445
        8446
      ];

      virtualisation.memorySize = 2048;
    };

  nodes.caller =
    { ... }:
    {
      environment.systemPackages = [ asker ];
    };

  testScript = ''
    import json

    machine.wait_for_unit("ownsecret.service")
    machine.wait_for_open_port(8443)

    free = machine.succeed("""${call "CheckAddress" checkAddress}""")
    assert "ADDRESS_AVAILABILITY_AVAILABLE" in free, free

    machine.succeed("ownsecret-sign sign-up > /tmp/create-account.json")
    machine.succeed("""${call "CreateAccount" "/tmp/create-account.json"}""")
    taken = machine.succeed("""${call "CheckAddress" checkAddress}""")
    assert "ADDRESS_AVAILABILITY_TAKEN" in taken, taken

    machine.succeed("systemd-run --unit=ownsecret-watched ${counting "watched" 105 watching}")
    machine.wait_until_succeeds("grep heartbeat /tmp/watched.out", timeout=60)

    machine.succeed("mv /tmp/ownsecret-device.key /tmp/ownsecret-device.key.held")
    stranger = machine.fail("""${watching} 2>&1""")
    assert "PermissionDenied" in stranger, stranger
    machine.succeed("mv /tmp/ownsecret-device.key.held /tmp/ownsecret-device.key")

    page = machine.succeed("curl -sf --max-time 60 http://127.0.0.1:8443/")
    assert "<title>OwnSecret</title>" in page, page
    build = json.loads(machine.succeed("curl -sf --max-time 60 http://127.0.0.1:8443/build.json"))["build"]
    for asset, kind in [("main.dart.wasm", "application/wasm"), ("main.dart.mjs", "javascript"), ("main.dart.js", "javascript")]:
        said = machine.succeed(f"curl -sf --max-time 60 -o /dev/null -w '%{{content_type}}' http://127.0.0.1:8443/{build}/{asset}")
        assert kind in said, (asset, said)

    headers = machine.succeed("curl -sf --max-time 60 -o /dev/null -D - http://127.0.0.1:8443/").lower()
    assert "cache-control: no-cache" in headers, headers
    tag = [line.split(": ", 1)[1].strip() for line in headers.splitlines() if line.startswith("etag: ")][0]
    known = machine.succeed(f"curl -s --max-time 60 -o /dev/null -w '%{{http_code}}' -H 'if-none-match: {tag}' http://127.0.0.1:8443/")
    assert known == "304", known

    machine.wait_for_unit("nginx.service")
    machine.wait_for_open_port(8446)
    proxiedPage = machine.succeed("curl -sf --max-time 60 http://127.0.0.1:8446/")
    assert "<title>OwnSecret</title>" in proxiedPage, proxiedPage
    proxiedWasm = machine.succeed(f"curl -sf --max-time 60 -o /dev/null -w '%{{content_type}}' http://127.0.0.1:8446/{build}/main.dart.wasm")
    assert "application/wasm" in proxiedWasm, proxiedWasm
    machine.succeed("systemd-run --unit=ownsecret-proxied ${counting "proxied" 30 watchingProxied}")

    unary = machine.succeed("ownsecret-ask 127.0.0.1:8446 unary@example.org")
    assert "ADDRESS_AVAILABILITY_AVAILABLE" in unary, unary

    webUnary = json.loads(machine.succeed("ownsecret-web 127.0.0.1:8446 check web@example.org"))
    assert webUnary["http"] == 200, webUnary
    assert webUnary["type"] == "application/grpc-web+proto", webUnary
    assert webUnary["grpc-status"] == "0" and webUnary["messages"] == 1, webUnary

    webFailed = json.loads(machine.succeed("ownsecret-web 127.0.0.1:8446 check not-an-address"))
    assert webFailed["grpc-status"] == "3" and webFailed["messages"] == 0, webFailed

    webStream = json.loads(machine.succeed("ownsecret-web 127.0.0.1:8446 watch"))
    assert webStream["messages"] == 1 and "grpc-status" not in webStream, webStream

    caller.wait_for_unit("multi-user.target")
    caller.succeed(
        "for n in $(seq 1 ${toString farPastAPersonsPace}); do "
        "ownsecret-ask machine:8446 flood-$n@example.org > /dev/null 2>&1 || true; done"
    )
    flooded = caller.fail("ownsecret-ask machine:8446 flood-last@example.org 2>&1")
    assert "ResourceExhausted" in flooded, flooded
    beside = machine.succeed("ownsecret-ask 127.0.0.1:8446 beside@example.org 2>&1")
    assert "ADDRESS_AVAILABILITY_AVAILABLE" in beside, beside

    machine.succeed("""${serving "ownsecret-plain" 8448 ""}""")
    machine.wait_for_open_port(8448)
    machine.succeed(
        "for n in $(seq 1 ${toString farPastAPersonsPace}); do "
        "ownsecret-ask 127.0.0.1:8448 named-$n@example.org "
        "-H \"x-forwarded-for: 203.0.113.$n\" > /dev/null 2>&1 || true; done"
    )
    named = machine.fail(
        "ownsecret-ask 127.0.0.1:8448 named-last@example.org "
        "-H \"x-forwarded-for: 203.0.113.200\" 2>&1"
    )
    assert "ResourceExhausted" in named, named

    machine.succeed("""${serving "ownsecret-crowd" 8447 ""}""")
    machine.wait_for_open_port(8447)
    machine.succeed("""${callAt "127.0.0.1:8447" "CreateAccount" "/tmp/create-account.json"}""")
    machine.succeed("systemd-run --unit=ownsecret-held ${crowding}")
    machine.wait_until_succeeds(
        "test $(grep -l heartbeat /tmp/held-*.out | wc -l) -eq ${toString atOnce}", timeout=180
    )
    crowded = machine.fail("""${watchingAt "127.0.0.1:8447"} 2>&1""")
    assert "ResourceExhausted" in crowded, crowded

    machine.succeed("""${serving "ownsecret-moved" 8449 "--existing-database"}""")
    machine.wait_until_succeeds("journalctl -u ownsecret-moved | grep -F 'there is no database'")
    machine.fail("test -e /tmp/ownsecret-moved.db")
    machine.fail("ss -ltn | grep -F ':8449'")

    machine.succeed("""${serving "ownsecret-quiet" 8444 ""}""")
    machine.wait_until_succeeds("ss -ltn | grep -F '127.0.0.1:8444'")
    machine.fail("ss -ltn | grep -F '0.0.0.0:8444'")

    machine.succeed("""${serving "ownsecret-wide" 8445 "--host 0.0.0.0"}""")
    machine.wait_for_open_port(8445)
    caller.succeed("ownsecret-ask \"$(getent ahostsv4 machine | awk '{ print $1; exit }')\":8445 wide@example.org")
    machine.fail("ownsecret-ask '[::1]:8445' wide@example.org -connect-timeout 5")
    machine.wait_until_succeeds("journalctl -u ownsecret-wide | grep -F server-exposed")

    # Before the account goes, and its streams with it.
    machine.wait_until_succeeds("test -e /tmp/proxied.beats", timeout=60)
    proxied = machine.succeed("cat /tmp/proxied.beats")
    assert int(proxied) >= 1, proxied
    machine.wait_until_succeeds("test -e /tmp/watched.beats", timeout=180)
    beats = machine.succeed("cat /tmp/watched.beats")
    assert int(beats) >= 5, beats

    listing = machine.succeed("ownsecret-accounts list")
    assert listing.strip() == "${address}", listing

    machine.succeed("echo n | ownsecret-accounts remove ${address}")
    assert machine.succeed("ownsecret-accounts list").strip() == "${address}"

    machine.succeed("echo y | ownsecret-accounts remove ${address}")
    assert machine.succeed("ownsecret-accounts list").strip() == ""
    removed = machine.fail("""${watching} 2>&1""")
    assert "Unauthenticated" in removed, removed
    again = machine.succeed("""${call "CheckAddress" checkAddress}""")
    assert "ADDRESS_AVAILABILITY_AVAILABLE" in again, again
  '';
}
