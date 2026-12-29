{ pkgs, ... }:
let
  python = pkgs.python3.withPackages (ps: [ ps.pykeepass ]);
  perl = pkgs.perl.withPackages (ps: [
    ps.FileKeePass
    ps.XMLParser
  ]);
in
{
  tasks.keepass-fixtures = {
    description = "Rewrite the KeePass databases the app's import tests read";
    body = ''
      set -euo pipefail
      cd "$(${pkgs.git}/bin/git rev-parse --show-toplevel)"
      into=mobile/test/keepass
      mkdir -p "$into"
      rm -f "$into"/sample.kdbx "$into"/sample.kdb "$into"/legacy.kdbx
      ${python}/bin/python3 ${./keepass/kdbx.py} "$into/sample.kdbx"
      ${perl}/bin/perl ${./keepass/kdb.pl} "$into/sample.kdb" "$into/legacy.kdbx"
    '';
  };
}
