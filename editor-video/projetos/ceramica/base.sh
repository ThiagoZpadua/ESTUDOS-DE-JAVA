#!/bin/bash
# Monta a base sem som (1080x1920, 30 fps) a partir de cortes.txt
set -e
cd "$(dirname "$0")"
B=../../brutos; T=tmp; mkdir -p $T; : > $T/lista.txt; i=0; t=0
grep -v '^#' cortes.txt | while read f s d v; do
  i=$((i+1)); o=$T/c$(printf %02d $i).mp4
  ffmpeg -nostdin -v error -y -ss $s -t $d -i $B/$f.mp4 -an \
    -vf "setpts=PTS/$v,scale=1080:1920:force_original_aspect_ratio=increase,crop=1080:1920,fps=30,format=yuv420p" \
    -c:v libx264 -crf 18 -preset fast -g 30 $o
  echo "file 'c$(printf %02d $i).mp4'" >> $T/lista.txt
done
ffmpeg -v error -y -f concat -safe 0 -i $T/lista.txt -c copy assets/base.mp4
ffprobe -v error -show_entries format=duration -of csv=p=0 assets/base.mp4
