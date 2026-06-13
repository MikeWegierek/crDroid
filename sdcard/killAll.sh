#!/data/data/com.termux/files/usr/bin/bash
export PATH=/data/data/com.termux/files/usr/bin:$PATH

proxy="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
k1="$proxy/killlist.usr.json"
k2="$proxy/killlist.sys.json"

killList() {
  local file="$1"
  /data/data/com.termux/files/usr/bin/jq -r '.apps[].package_name' "$file" | while IFS= read -r pkg; do
    [ -z "$pkg" ] && continue
    echo "Killing: $pkg"
    pid=$(pidof "$pkg" 2>/dev/null)
    cmd activity force-stop "$pkg" 2>/dev/null
    [ -n "$pid" ] && kill -9 "$pid" 2>/dev/null
  done
}

case "$1" in
  1 | "") [ -f "$k1" ] && killList "$k1" ;;
  2)      [ -f "$k2" ] && killList "$k2" ;;
  0)
    [ -f "$k1" ] && killList "$k1"
    [ -f "$k2" ] && killList "$k2"
    ;;
  *) echo "Usage: $0 [1|2|0]"; exit 1 ;;
esac
