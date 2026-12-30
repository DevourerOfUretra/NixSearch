#!/usr/bin/env bash
q="$1" awk -F'\t' 'BEGIN { q = tolower(ENVIRON["q"]) }
{ n = tolower($1); s = 0
  if (n == q) s = 4; else if (index(n, q) == 1) s = 3
  else if (index(n, q)) s = 2; else if (index(tolower($3), q)) s = 1
  if (s) print s "\t" length($1) "\t" $0 }' "$2" | sort -t$'\t' -k1,1nr -k2,2n | head -n 30
