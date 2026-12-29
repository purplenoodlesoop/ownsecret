packages:
{
  config,
  lib,
  pkgs,
  ...
}:
let
  inherit (lib)
    concatMap
    mkEnableOption
    mkIf
    mkOption
    optionals
    types
    ;

  cfg = config.services.ownsecret;

  tool = pkgs.writeShellScriptBin "ownsecret-accounts" ''
    exec ${pkgs.util-linux}/bin/runuser -u ownsecret -- \
      ${cfg.package}/bin/ownsecret-server accounts --database ${cfg.database} "$@"
  '';
in
{
  options.services.ownsecret = {
    enable = mkEnableOption "the OwnSecret server";

    package = mkOption {
      type = types.package;
      default = pkgs.ownsecret-server;
      defaultText = lib.literalExpression "pkgs.ownsecret-server";
      description = ''
        The server to run. The flake's `overlays.default` puts it in `pkgs`;
        a host that does not take that overlay names the package itself.
      '';
    };

    host = mkOption {
      type = types.str;
      default = "127.0.0.1";
      description = ''
        The IP address to listen on. The app is told an https URL and reaches
        the server through it, so whatever terminates TLS is what this
        answers, and exposing it further is the host's own decision.

        TLS is terminated in front of this server rather than by it. One way
        of doing that, whole:

        ```nix
        services.ownsecret = {
          enable = true;
          registration.mode = "open";
        };

        services.nginx = {
          enable = true;
          virtualHosts."vault.example.org" = {
            enableACME = true;
            forceSSL = true;
            locations."/" = {
              extraConfig = '''
                grpc_pass grpc://127.0.0.1:8443;
                grpc_read_timeout 1h;
                grpc_send_timeout 1h;
                client_max_body_size 16m;
                grpc_set_header X-Forwarded-For $remote_addr;
                grpc_set_header Content-Length $content_length;
              ''';
            };
          };
        };

        security.acme.acceptTerms = true;
        security.acme.defaults.email = "someone@example.org";
        ```

        Nothing above has to be told what the server calls itself: a device
        asks the server for that and the server compares what comes back
        with what it drew when it started, so a call still proves itself
        through a proxy, and a proxy cannot rewrite what it never carries.
      '';
    };

    port = mkOption {
      type = types.port;
      default = 8443;
      description = "The port to listen on.";
    };

    page = mkOption {
      type = types.nullOr types.path;
      default = packages.${pkgs.stdenv.hostPlatform.system}.ownsecret-web;
      defaultText = lib.literalMD "the `ownsecret-web` package of this flake";
      description = ''
        The app built for a web browser, which the server serves at its own
        address beside the calls, so a browser opening that address runs
        OwnSecret. `null` serves the calls alone.

        A browser runs whatever page this server serves it, so whoever runs
        the server is trusted with what a browser opens here.
      '';
    };

    database = mkOption {
      type = types.path;
      default = "/var/lib/ownsecret/ownsecret.db";
      description = ''
        Where the database lives. It is made on the first start, and holds
        only sealed entries and what the server needs to route them.
      '';
    };

    createDatabase = mkOption {
      type = types.bool;
      default = true;
      description = ''
        Whether to make an empty database when there is none. `false` is for a
        server that is moved here: it then does not start, and answers nobody,
        until its database is in place.
      '';
    };

    registration = {
      mode = mkOption {
        type = types.enum [
          "open"
          "listed"
        ];
        description = ''
          Who may sign up on this server: `open` for anyone who can reach
          it, `listed` for only the addresses in `allowedAddresses`. There
          is no default -- a server exposed to a network answers one way or
          the other, and which is not for this module to pick.

          It gates registering and nothing else: an account already held
          goes on working whether or not its address is listed.
        '';
      };

      allowedAddresses = mkOption {
        type = types.listOf types.str;
        default = [ ];
        example = [ "someone@example.org" ];
        description = ''
          The addresses that may sign up, when `mode` is `listed`. Read only
          then, and at least one address is needed.
        '';
      };
    };
  };

  config = mkIf cfg.enable {
    assertions = [
      {
        assertion = cfg.registration.mode == "open" -> cfg.registration.allowedAddresses == [ ];
        message = "services.ownsecret.registration.allowedAddresses is read only when mode is \"listed\".";
      }
      {
        assertion = cfg.registration.mode == "listed" -> cfg.registration.allowedAddresses != [ ];
        message = "services.ownsecret.registration.mode = \"listed\" needs at least one allowed address.";
      }
    ];

    users.users.ownsecret = {
      isSystemUser = true;
      group = "ownsecret";
      description = "The OwnSecret server";
    };

    users.groups.ownsecret = { };

    environment.systemPackages = [ tool ];

    systemd.services.ownsecret = {
      description = "OwnSecret server";
      wantedBy = [ "multi-user.target" ];
      after = [ "network.target" ];

      serviceConfig = {
        ExecStart =
          let
            allowed = concatMap (address: [ "--allow-address ${address}" ]) cfg.registration.allowedAddresses;
            registration = if cfg.registration.mode == "open" then [ "--open-registration" ] else allowed;
          in
          lib.concatStringsSep " " (
            [
              "${cfg.package}/bin/ownsecret-server"
              "serve"
              "--host ${cfg.host}"
              "--port ${toString cfg.port}"
              "--database ${cfg.database}"
              "--behind-proxy"
            ]
            ++ optionals (!cfg.createDatabase) [ "--existing-database" ]
            ++ optionals (cfg.page != null) [ "--page ${cfg.page}" ]
            ++ registration
          );

        User = "ownsecret";
        Group = "ownsecret";
        StateDirectory = "ownsecret";
        StateDirectoryMode = "0700";
        Restart = "on-failure";

        ProtectSystem = "strict";
        ProtectHome = true;
        PrivateTmp = true;
        PrivateDevices = true;
        PrivateUsers = true;
        NoNewPrivileges = true;
        LockPersonality = true;
        MemoryDenyWriteExecute = true;
        ProtectClock = true;
        ProtectControlGroups = true;
        ProtectHostname = true;
        ProtectKernelLogs = true;
        ProtectKernelModules = true;
        ProtectKernelTunables = true;
        ProtectProc = "invisible";
        RemoveIPC = true;
        RestrictNamespaces = true;
        RestrictRealtime = true;
        RestrictSUIDSGID = true;
        SystemCallArchitectures = "native";
        SystemCallFilter = [
          "@system-service"
          "~@privileged"
          "~@resources"
        ];
        RestrictAddressFamilies = [
          "AF_INET"
          "AF_INET6"
          "AF_UNIX"
        ];
        CapabilityBoundingSet = optionals (cfg.port < 1024) [ "CAP_NET_BIND_SERVICE" ];
        AmbientCapabilities = optionals (cfg.port < 1024) [ "CAP_NET_BIND_SERVICE" ];
      };
    };
  };
}
