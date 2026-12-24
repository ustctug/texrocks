#!/usr/bin/env bash
set -e
WD="$(dirname "$(dirname "$(readlink -f "$0")")")"

"$WD/scripts/upload.sh" ./*.rock
luarocks-admin make-manifest .
zip "manifest-$LUA_VERSION.zip" "manifest-$LUA_VERSION"
"$WD/scripts/process-index.html.pl" index.html
rm -f ./*.rockspec manifest{,-5.{1..5}}
