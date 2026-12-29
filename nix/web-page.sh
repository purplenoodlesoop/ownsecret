# Puts everything a new version changes under a folder named after its content,
# so a browser that holds an old copy of a file never mixes it into a new page.
# Beside it stay the page, which names that folder, and build.json, which tells
# a page a browser has kept whether it is still the one the server has.
set -euo pipefail

page="$1"
cd "$page"
# The fonts stay the same from version to version, so they have a folder of their own.
fonts="$(find fonts -type f -print0 | sort -z | xargs -0 sha256sum | sha256sum | cut -c1-16)"
mv fonts "$fonts"
build="$(find . -type f -print0 | sort -z | xargs -0 sha256sum | sha256sum | cut -c1-16)"

moving=()
for one in *; do
  case "$one" in
    "$fonts" | index.html | icons | manifest.json | flutter_service_worker.js | sqlite3-*.wasm | drift_worker-*.js) ;;
    *) moving+=("$one") ;;
  esac
done
mkdir "$build"
mv "${moving[@]}" "$build/"

sed -i.was \
  -e "s#data-build=\"\" data-at=\"\"#data-build=\"$build\" data-at=\"/$build/\"#" \
  -e "s#data-fonts=\"\"#data-fonts=\"/$fonts/\"#" \
  -e "s#src=\"start.js\"#src=\"/$build/start.js\"#" \
  -e "s#src=\"watch.js\"#src=\"/$build/watch.js\"#" \
  index.html
rm index.html.was
grep -q "/$build/start.js" index.html
grep -q "/$build/watch.js" index.html
grep -q "data-build=\"$build\"" index.html
grep -q "data-fonts=\"/$fonts/\"" index.html
printf '{"build":"%s"}\n' "$build" > build.json
