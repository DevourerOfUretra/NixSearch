#!/usr/bin/env bash
set -euo pipefail
dir="$1"; mkdir -p "$dir"
exec 9>"$dir/lock"; flock -n 9 || exit 0
sys=$(readlink -f /run/current-system)
[[ -s "$dir/index.tsv" && "$(cat "$dir/system" 2>/dev/null || true)" == "$sys" ]] && exit 0
exec 2>"$dir/build.log"
nix search nixpkgs '^' --json \
  | jq -r 'to_entries[] | [(.key | sub("^legacyPackages\\.[^.]+\\."; "")), .value.version, .value.description] | @tsv' \
  > "$dir/index.tmp"
[[ -s "$dir/index.tmp" ]]
mv "$dir/index.tmp" "$dir/index.tsv"
echo "$sys" > "$dir/system"
