#!/usr/bin/env bash
set -e

for i; do
  lx --lua-version=5.3 install "$i"
done
lx --lua-version=5.3 list --output-format=json |
  jq -Sr 'keys[] | "lx --lua-version=5.3 pack \(.)"' |
  bash
