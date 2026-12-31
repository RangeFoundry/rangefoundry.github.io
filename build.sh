#!/bin/sh
# build.sh <checkout of RangeFoundry/RangeFoundry> <new output folder>
# The committed landing page, the Shotbook app under shotbook/, and the pages for search engines. The packages of the app are installed and built before.
set -eu
source=$1
out=$2

# the app's own build accepts an imprint without a phone number, and none at all
for name in NAME ADDRESS PHONE EMAIL; do
  eval "value=\${VITE_IMPRINT_$name:-}"
  [ -n "$value" ] || { echo "VITE_IMPRINT_$name is missing." >&2; exit 1; }
done
# sharing photos stays off
unset VITE_INTAKE_URL VITE_BOT_CHECK_KEY VITE_SHARING_OFF
# the app links to the source of this commit; a version that does not know the value ignores it
VITE_SOURCE_COMMIT=$(git -C "$source" rev-parse HEAD)
export VITE_SOURCE_COMMIT

mkdir "$out"
git archive HEAD | tar -x -C "$out"
[ -s "$out/index.html" ] || { echo "There is no landing page." >&2; exit 1; }
rm -rf "$out/.github" "$out/README.md" "$out/build.sh" "$out/shotbook.ref"
# Shotbook/ forwards to shotbook/: on a disk that ignores case, such as most Macs', one would overwrite the other
[ ! -e "$out/shotbook" ] || { echo "The output folder needs a disk that tells Shotbook from shotbook." >&2; exit 1; }

(cd "$source/shotbook" && pnpm --filter @rangefoundry/shotbook run build)
cp -R "$source/shotbook/apps/web/dist" "$out/shotbook"
rm -r "$out/shotbook/.vite"
for file in index.html sw.js licenses.txt manifest.webmanifest; do
  [ -s "$out/shotbook/$file" ] || { echo "The build has no $file." >&2; exit 1; }
done
# an app without the picture of itself: the pages show the one of RangeFoundry when shared
[ -s "$out/shotbook/screenshots/preview.png" ] || cp "$out/og.png" "$out/shotbook/screenshots/preview.png"

# the pages on guides, target faces and disciplines; an app without them gets no links to them
if [ -e "$source/shotbook/apps/search-pages" ]; then
  node "$source/shotbook/apps/search-pages/src/index.ts" "$out"
else
  sed -i '/<!-- pages:/,/<!-- \/pages -->/d' "$out/index.html" "$out/de/index.html"
fi
