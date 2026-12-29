# The hash, as a policy names it, of the one script inside the page.
set -euo pipefail

script="$(mktemp)"
trap 'rm -f "$script"' EXIT
[ "$(grep -c '<script>' "$1")" = 1 ]
perl -0ne 'print $1 if m{<script>(.*?)</script>}s' "$1" >"$script"
printf 'sha256-%s\n' "$(openssl dgst -sha256 -binary "$script" | base64)"
