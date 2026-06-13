#!/data/data/com.termux/files/usr/bin/bash
dir='/storage/emulated/0/.apk'
cd "$dir"

for f in *.apk; do
  echo "$f" | grep -qE '^\.[a-z][A-Za-z0-9]+\.apk$' && continue  # skip already renamed

  base="${f%.apk}"
  new=$(echo "$base" |
    sed -E 's/[ _.-]?v?[0-9]+([._-]?[0-9a-zA-Z]+)*.*$//' |
    tr '[:upper:]' '[:lower:]' |
    sed -E 's/[^[:alnum:]]+/ /g' |
    sed -E 's/\b(mod|pro|premium|nocheck)\b//g' |
    sed -E 's/[^[:alnum:]]+//g')

  [ -n "$new" ] && new=".$(echo "${new:0:1}")${new:1}" || new=".apk"
  mv -n "$f" "$new.apk"
done
