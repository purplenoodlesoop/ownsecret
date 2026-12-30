---
title: Running a server
section: Your server
order: 6
---

# Running a server

The server is one program with one SQLite file. It runs on Linux and macOS and is built with [Nix](https://nixos.org).

You decide who may sign up: either the addresses you list or anybody who can reach the server. The server doesn’t start until you’ve said which.

## With Nix

```sh
nix run github:purplenoodlesoop/ownsecret#ownsecret-server -- serve \
  --database ./ownsecret.db --allow-address someone@example.org \
  --page "$(nix build --no-link --print-out-paths \
    github:purplenoodlesoop/ownsecret#ownsecret-web)"
```

Give `--allow-address` once for each address, or `--open-registration` instead. `--page` serves the web version; leave it out and the server only answers the apps. `--help` shows the rest.

## On NixOS

```nix
{
  inputs.ownsecret.url = "github:purplenoodlesoop/ownsecret";

  # In the configuration of the host:
  imports = [ ownsecret.nixosModules.default ];

  services.ownsecret = {
    enable = true;
    registration = {
      mode = "listed";
      allowedAddresses = [ "someone@example.org" ];
    };
  };
}
```

## Put https in front

The server listens on `127.0.0.1:8443` and speaks no TLS. The apps insist on https, so something in front of it needs a certificate and must pass gRPC on. With nginx on NixOS, that looks like this:

```nix
services.nginx = {
  enable = true;
  virtualHosts."vault.example.org" = {
    enableACME = true;
    forceSSL = true;
    locations."/" = {
      extraConfig = ''
        grpc_pass grpc://127.0.0.1:8443;
        grpc_read_timeout 1h;
        grpc_send_timeout 1h;
        client_max_body_size 16m;
        grpc_set_header X-Forwarded-For $remote_addr;
        grpc_set_header Content-Length $content_length;
      '';
    };
  };
};

security.acme.acceptTerms = true;
security.acme.defaults.email = "someone@example.org";
```

The NixOS module tells the server that something stands in front of it. If you start the server by hand behind a proxy, add `--behind-proxy` so that it counts calls for each caller instead of for the proxy.

Some calls may reach that proxy through another one of your own, such as the end of a tunnel. Everybody who comes that way counts as one caller until you name the tunnel as an address or a network in `services.ownsecret.trustedProxies`, or with `--trusted-proxy` when running by hand. The proxy in front also has to keep the `X-Forwarded-For` header it gets from there: with Traefik that is `entryPoints.<name>.forwardedHeaders.trustedIPs`, and with nginx `$proxy_add_x_forwarded_for` in place of `$remote_addr`. Name only proxies, since a caller at any of those addresses could pass for anybody.

`https://vault.example.org` is then the address you type into the app.

## One name, at home and away

The server has one address, which every device uses and every link carries, so it should work at home as well as away. Let the DNS of your own network, often the router’s, answer `vault.example.org` with the server’s private address, and your public DNS answer the same name with your public one. That is called split DNS: the certificate fits in both places, and nothing in the app has to change when you leave the house.

## The accounts on it

```sh
ownsecret-server accounts --database ./ownsecret.db list
ownsecret-server accounts --database ./ownsecret.db remove someone@example.org
```

On NixOS the command is `ownsecret-accounts`, which already knows where the database is. Removing an account asks for confirmation first; after that, its entries are gone from all of its devices.

Taking an address off the list doesn’t lock anybody out, because the list is only about signing up.

## Copies, and moving house

Everything is in the database file and, if there is one, the file beside it ending in `-wal`. Stop the server before you copy them.

To move the server, stop the old one, copy both files and start the new one with `--existing-database`, or with `createDatabase = false` on NixOS. That way it won’t start without its database, instead of making an empty one.

If a server is empty or older than a device, the device never erases itself; it says that the server doesn’t know it and keeps what it has.
