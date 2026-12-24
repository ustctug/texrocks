#!/usr/bin/env sh
set -e
cd "$(dirname "$(dirname "$(readlink -f "$0")")")"

luarocks --lua-version=5.3 pack luahbtex
scripts/deploy.sh bibtex makeindex luaprompt luafilesystem lua-cjson minijinja-lua
