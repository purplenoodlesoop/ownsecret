{
  pkgs,
  lib,
  config,
}:
let
  inherit (config.flake.packages) ownsecret-server ownsecret-web;

  python = pkgs.python3.withPackages (ps: [
    ps.playwright
    ps.websocket-client
  ]);

  webkit = pkgs.playwright-driver.browsers.override {
    withChromium = false;
    withChromiumHeadlessShell = false;
    withFfmpeg = false;
    withFirefox = false;
  };

  nginx = pkgs.writeText "ownsecret-webkit-nginx.conf" ''
    daemon off;
    pid run/nginx.pid;
    error_log stderr;
    events { }
    http {
      access_log off;
      client_body_temp_path run/body;
      proxy_temp_path run/proxy;
      fastcgi_temp_path run/fastcgi;
      uwsgi_temp_path run/uwsgi;
      scgi_temp_path run/scgi;
      server {
        listen 127.0.0.1:8449 ssl;
        listen 127.0.0.1:8450;
        http2 on;
        ssl_certificate @here@/cert.pem;
        ssl_certificate_key @here@/key.pem;
        location / {
          grpc_pass grpc://127.0.0.1:8443;
          grpc_read_timeout 1h;
          client_max_body_size 16m;
          grpc_set_header X-Forwarded-For $remote_addr;
          grpc_set_header Content-Length $content_length;
        }
      }
    }
  '';
in
pkgs.runCommand "ownsecret-webkit"
  {
    nativeBuildInputs = [
      pkgs.curl
      pkgs.nginx
      pkgs.openssl
      python
    ];
    PLAYWRIGHT_BROWSERS_PATH = webkit;
    PLAYWRIGHT_SKIP_VALIDATE_HOST_REQUIREMENTS = "true";
    LIBGL_DRIVERS_PATH = "${pkgs.mesa}/lib/dri";
    __EGL_VENDOR_LIBRARY_FILENAMES = "${pkgs.mesa}/share/glvnd/egl_vendor.d/50_mesa.json";
    LIBGL_ALWAYS_SOFTWARE = "1";
    FONTCONFIG_FILE = pkgs.makeFontsConf { fontDirectories = [ pkgs.dejavu_fonts ]; };
  }
  ''
    export HOME="$PWD/home" XDG_RUNTIME_DIR="$PWD/runtime"
    mkdir -p "$HOME" run
    install -d -m700 "$XDG_RUNTIME_DIR"
    openssl req -x509 -newkey rsa:2048 -nodes -days 2 -keyout key.pem -out cert.pem \
      -subj /CN=localhost -addext subjectAltName=DNS:localhost 2> /dev/null
    cp -r --no-preserve=mode --preserve=timestamps ${ownsecret-web} page

    ${ownsecret-server}/bin/ownsecret-server serve --database "$PWD/ownsecret.db" \
      --behind-proxy --open-registration --page "$PWD/page" > server.log 2>&1 &
    substitute ${nginx} nginx.conf --subst-var-by here "$PWD"
    nginx -p "$PWD" -e stderr -c "$PWD/nginx.conf" > nginx.log 2>&1 &
    trap 'kill $(jobs -p) || true' EXIT
    logs() { cat server.log nginx.log; exit 1; }
    curl --silent --insecure --retry 30 --retry-all-errors --retry-delay 1 \
      --output /dev/null https://localhost:8449/ || logs

    drives() {
      timeout 200 python3 ${./browser}/drive.py "$1" webkit "$2" "''${@:3}" 2>&1 | tee said || true
      grep -q "^$1: held" said || logs
    }

    https=https://localhost:8449
    drives keeps "$https" kept@example.org
    drives links "$https" linked@example.org
    link="$(sed -n 's/^link: //p' said)"
    drives opens "$https" "$link"
    drives pastes "$https" "$link"
    drives returns "$https" returned@example.org
    drives writes "$https" written@example.org
    drives renews http://localhost:8450 bash ${./browser}/deploy.sh "$PWD/page"
    touch "$out"
  ''
