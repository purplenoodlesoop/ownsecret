# What filling in passwords goes by: which addresses belong together, and the rules in Kotlin held to vectors/.
{
  check,
  parts,
  pkgs,
  ...
}:
{
  public-suffixes = pkgs.runCommandLocal "public-suffixes" { } ''
    ${pkgs.python3Minimal}/bin/python3 - \
      ${pkgs.publicsuffix-list}/share/publicsuffix/public_suffix_list.dat > "$out" <<'EOF'
    import sys

    def plain(label):
        return label if label.isascii() else "xn--" + label.encode("punycode").decode()

    with open(sys.argv[1], encoding="utf-8") as listed:
        rules = [line.split()[0] for line in listed if line.strip() and not line.startswith("//")]

    for rule in sorted({".".join(plain(label) for label in rule.lower().split(".")) for rule in rules}):
        print(rule)
    EOF
    test "$(wc -l < "$out")" -gt 5000
  '';

  fill-kotlin = check {
    tools = [
      pkgs.kotlin
      pkgs.jdk17_headless
    ];
    run = ''
      export HOME="$TMPDIR"
      kotlinc ${../mobile/android/app/src/main/kotlin/com/example/ownsecret/fill/Sites.kt} \
        ${./fill/SitesTest.kt} -include-runtime -d sites.jar
      java -jar sites.jar ${parts.public-suffixes} ${../vectors}
    '';
  };
}
