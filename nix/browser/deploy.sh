# Stands for a deploy: the same app under another build's name.
set -euo pipefail

page="$1"
old="$(sed -E 's/.*"build":"([^"]*)".*/\1/' "$page/build.json")"
new="$(printf '%s' "$old" | tr '0-9a-f' '1-9a-f0')"
mv "$page/$old" "$page/$new"
sed -i.was "s/$old/$new/g" "$page/index.html" "$page/build.json"
rm "$page/index.html.was" "$page/build.json.was"
