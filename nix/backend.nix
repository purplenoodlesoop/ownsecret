# The server (backend/), in Kelp.
{
  pkgs,
  lib,
  kelp,
  ownsecret,
  ...
}:
let
  inherit (pkgs.stdenv.hostPlatform) system;
  inherit (kelp.inputs.nixpkgs.legacyPackages.${system}) go protobuf;
  tools = kelp.packages.${system};

  project = kelp.lib.project {
    src = ../backend;
    main.ownsecret-server = "Main";
    systems = [ system ];
    testFiles = pkgs: {
      vectors = ownsecret.vectorsSrc;
      # What an earlier server left behind, kept as text.
      "earlier.db" =
        pkgs.runCommandLocal "ownsecret-earlier-db" { nativeBuildInputs = [ pkgs.sqlite ]; }
          ''
            sqlite3 "$out" < ${../backend/recorded/earlier.sql}
          '';
    };
  };

  # The release build. A program holds the paths of Go's own sources, for the lines of a crash, and
  # a host would download all of Go for them.
  ownsecret-server = project.packages.${system}.ownsecret-server-release.overrideAttrs (old: {
    nativeBuildInputs = old.nativeBuildInputs ++ [ pkgs.removeReferencesTo ];
    postFixup = ''
      remove-references-to -t ${go} "$out/bin/ownsecret-server"
    '';
    disallowedReferences = [ go ];
  });

  # Ownsecret/V1, as protoc-gen-kelp writes it from the contract.
  proto-kelp =
    pkgs.runCommandLocal "ownsecret-proto-kelp"
      {
        nativeBuildInputs = [
          protobuf
          tools.kelp
          tools.protoc-gen-kelp
        ];
      }
      ''
        mkdir "$out"
        protoc -I ${ownsecret.protoSrc} --kelp_out="$out" \
          --kelp_opt=types=${../backend/ownsecret.types} \
          ${ownsecret.protoFiles}
        kelp fmt "$out"
      '';
in
{
  flake.packages = { inherit ownsecret-server proto-kelp; };

  # nix build .#check, .#test.<Module> and .#doc, as in every project of Kelp.
  flake.output.legacyPackages = project.legacyPackages.${system};

  flake.output.checks = lib.mapAttrs' (name: lib.nameValuePair "backend-${name}") (
    project.checks.${system}
    // {
      contract = pkgs.runCommandLocal "ownsecret-contract-check" { } ''
        diff -ru ${../backend/Ownsecret} ${proto-kelp}/Ownsecret || {
          echo "the contract changed: nix run .#codegen"
          exit 1
        }
        touch "$out"
      '';
    }
  );

  tasks.deps = {
    description = "Bring the backend's go.mod, go.sum and vendor.hash up to date with its imports";
    body = ''
      cd "$(${pkgs.git}/bin/git rev-parse --show-toplevel)/backend"
      exec ${project.apps.${system}.deps.program}
    '';
  };
}
