---
title: Running a server
section: Your server
order: 6
---

# Running a server

The server is one program with one SQLite file. It runs on Linux and macOS and is built with [Nix](https://nixos.org).

You decide who may sign up: either the addresses you list, or anybody who can reach the server. The server doesn’t start until you’ve said which.

## With Nix

```sh
nix run github:purplenoodlesoop/ownsecret#ownsecret-server -- serve \
  --database ./ownsecret.db --allow-address someone@example.org \
  --page "$(nix build --no-link --print-out-paths \
    github:purplenoodlesoop/ownsecret#ownsecret-web)"
```

Give `--allow-address` once for each address, or `--open-registration` instead. `--page` is the version for browsers and can be left out, and then the server only answers the apps. `--help` says the rest.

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

The server listens on `127.0.0.1:8443` and speaks no TLS. The apps insist on https, so something in front of it needs a certificate and has to pass gRPC on. With nginx on NixOS that is:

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

The module tells the server that something stands in front of it. If you start the server by hand behind a proxy, add `--behind-proxy`, so that it counts calls for each caller and not for the proxy.

Some calls may reach that proxy through another one of your own, such as the end of a tunnel. Everybody who comes that way counts as one caller, until you name the tunnel in `services.ownsecret.trustedProxies`, or with `--trusted-proxy` by hand, as an address or a network. The proxy in front also has to keep the `X-Forwarded-For` it gets from there: with Traefik that is `entryPoints.<name>.forwardedHeaders.trustedIPs`, and with nginx `$proxy_add_x_forwarded_for` in place of `$remote_addr`. Name nothing but proxies, since a caller at such an address could pass for anybody.

`https://vault.example.org` is then what you type into the app.

## One name, at home and away

The server has one address, which every device uses and every link carries, so it should work at home as well as away. Let the DNS of your own network, often the router’s, answer `vault.example.org` with the server’s private address, and your public DNS answer the same name with your public one. That is called split DNS: the certificate fits in both places, and nothing in the app has to change when you leave the house.

## The accounts on it

```sh
ownsecret-server accounts --database ./ownsecret.db list
ownsecret-server accounts --database ./ownsecret.db remove someone@example.org
```

On NixOS the command is `ownsecret-accounts`, and it knows where the database is. Removing an account asks first, and then its entries are gone from all of its devices.

Taking an address off the list doesn’t lock anybody out. The list is only about signing up.

## Copies, and moving house

Everything is in the database file and in the one beside it that ends in `-wal`, if there is one. Stop the server before you copy them.

To move the server, stop the old one, copy both files and start the new one with `--existing-database`, or on NixOS with `createDatabase = false`. Then it doesn’t start without its database, where it would otherwise make an empty one.

A device never erases itself because a server is empty or older than it is. It says that the server doesn’t know it, and keeps what it has.
