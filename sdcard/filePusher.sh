#!/data/data/com.termux/files/usr/bin/bash

dirwatch=(
  "/storage/emulated/0/Pictures"
  "/storage/emulated/0/Pictures/Screenshots"
  "/storage/emulated/0/DCIM"
  "/storage/emulated/0/DCIM/ReLens"
  "/storage/emulated/0/Download"
  "/storage/emulated/0/Documents/vFlat"
)

inotifywait -m -e close_write --format '%w%f' "${dirwatch[@]}" | while read -r f; do
  (
    sleep 2
    [ ! -s "$f" ] && exit
    prev_size=$(stat -c%s "$f")
    sleep 1
    [ "$(stat -c%s "$f")" -ne "$prev_size" ] && exit

    case "$f" in
      /storage/emulated/0/Pictures/Screenshots/*)
        mv "$f" /storage/emulated/0/DCIM/xss/
        ;;
      /storage/emulated/0/Pictures/Infinite\ Painter/* | \
      /storage/emulated/0/Pictures/WallpapersCraft/* | \
      /storage/emulated/0/Pictures/*)
        mv "$f" /storage/emulated/0/DCIM/
        ;;
      /storage/emulated/0/DCIM/ReLens/*)
        mv "$f" /storage/emulated/0/DCIM/cam/
        ;;
      /storage/emulated/0/DCIM/*.png)
        dims=$(identify -format "%wx%h" "$f" 2>/dev/null)
        [ "$dims" = "512x512" ] && mv "$f" /storage/emulated/0/DCIM/ico/
        ;;
#      /storage/emulated/0/Download/*.apk)
#        mv "$f" /storage/emulated/0/.apk/
#        ;;

	   /storage/emulated/0/Documents/vFlat/*)
	mv "$f" /storage/emulated/0/DCIM/ocr/
	;;

    esac
  ) &
done
