#!/bin/bash
shopt -s nocaseglob nullglob
cd ~/myweb
mkdir -p wallpapers/thumbs
for f in wallpapers/*.{jpg,jpeg,png,webp}; do
  [ -e "$f" ] || continue
  n=$(basename "$f")
  [ -e "wallpapers/thumbs/$n" ] || magick "$f" -resize 400x300^ -gravity center -extent 400x300 -quality 80 "wallpapers/thumbs/$n"
done
(cd wallpapers; ls *.jpg *.jpeg *.png *.webp 2>/dev/null | awk 'BEGIN{printf "["} {printf "%s\"%s\"", (NR>1?",":""), $0} END{print "]"}') > wallpapers/list.json
echo "ได้รูปทั้งหมด: $(ls wallpapers/*.{jpg,jpeg,png,webp} 2>/dev/null | wc -l) รูป"
