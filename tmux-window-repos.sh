#!/bin/sh
# usage: tmux-window-repos.sh <window_id> [max_len=38]
# prints [name|name|...] of distinct repo names (or dir basenames) for all panes in the window.
# Whole output (brackets and separators included) is at most max_len chars.
# Over budget: the longest names are shortened first (down to a shared cap), each ending in "..".
MAX="${2:-38}"
tmux list-panes -t "$1" -F '#{pane_current_path}' | sort -u | while IFS= read -r p; do
  basename "$(git -C "$p" rev-parse --show-toplevel 2>/dev/null || echo "$p")"
done | awk -v max="$MAX" '
!seen[$0]++ { n++; name[n]=$0; len[n]=length($0) }
function total(c,   i, s) { s=0; for (i=1;i<=n;i++) s += (len[i]<c ? len[i] : c); return s }
END {
  budget = max - 2 - (n-1)
  cap = 0; for (i=1;i<=n;i++) if (len[i]>cap) cap=len[i]
  while (cap > 1 && total(cap) > budget) cap--
  extra = budget - total(cap)          # leftover chars go to the longest names, one each
  out = ""
  for (i=1;i<=n;i++) {
    c = cap
    if (len[i] > cap && extra > 0) { c++; extra-- }
    s = name[i]
    if (len[i] > c) s = (c >= 3) ? substr(s,1,c-2) ".." : substr(s,1,c)
    out = out (i>1 ? "|" : "") s
  }
  print "[" out "]"
}'
