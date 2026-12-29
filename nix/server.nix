# The contract, and the server in backend/ that answers to it.
{
  proto,
  kelp,
  task,
  parts,
  pkgs,
  ...
}:
{
  contract = proto {
    src = ../proto;
    released = ../buf.baseline.binpb;
  };

  proto-baseline = task {
    about = "Take the contract as it is for the one that later changes must not break, where a break is meant";
    tools = [ pkgs.buf ];
    run = "buf build proto -o buf.baseline.binpb";
  };

  ownsecret-server = kelp {
    src = ../backend;
    main.ownsecret-server = "Main";
    messages = parts.contract;
    types = ../backend/ownsecret.types;
    testFiles = pkgs: {
      vectors = ../vectors;
      # What an earlier server left behind, kept as text.
      "earlier.db" =
        pkgs.runCommandLocal "ownsecret-earlier-db" { nativeBuildInputs = [ pkgs.sqlite ]; }
          ''
            sqlite3 "$out" < ${../backend/recorded/earlier.sql}
          '';
    };
  };

  builds-without-account = task {
    about = "Evaluate the server, the APK and the macOS build in an empty store with no credentials, as a checkout with no account would";
    tools = [
      pkgs.coreutils
      pkgs.nix
    ];
    run = ''
      # Nix takes no store below a link, as /tmp is one on a Mac.
      scratch="$(realpath "$(mktemp -d)")"
      trap 'chmod -R u+w "$scratch"; rm -rf "$scratch"' EXIT
      mkdir -p "$scratch/home" "$scratch/config" "$scratch/cache" "$scratch/etc"
      echo "experimental-features = nix-command flakes" > "$scratch/etc/nix.conf"
      : > "$scratch/config/nix.conf"
      for output in \
        packages.x86_64-linux.ownsecret-server.drvPath \
        packages.x86_64-linux.app-apk.drvPath \
        apps.x86_64-linux.latest.program \
        apps.aarch64-darwin.macos-app.program; do
        env -u NIX_CONFIG \
          HOME="$scratch/home" \
          XDG_CONFIG_HOME="$scratch/config" \
          XDG_CACHE_HOME="$scratch/cache" \
          NIX_CONF_DIR="$scratch/etc" \
          NIX_USER_CONF_FILES="$scratch/config/nix.conf" \
          nix eval --store "$scratch/store" --raw ".#$output" > /dev/null
        printf '%s\n' "$output evaluates"
      done
    '';
  };
}
