#!/usr/bin/env sh
set -e
cd "$(dirname "$(dirname "$(readlink -f "$0")")")"

luarocks --lua-version=5.3 pack luahbtex
lx --lua-version=5.3 pack bibtex
lx --lua-version=5.3 pack makeindex
lx --lua-version=5.3 pack luaprompt
lx --lua-version=5.3 pack luafilesystem
lx --lua-version=5.3 pack lua-cjson
lx --lua-version=5.3 pack minijinja-lua
