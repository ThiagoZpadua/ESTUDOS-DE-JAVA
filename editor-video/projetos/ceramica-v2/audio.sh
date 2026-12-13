#!/bin/bash
# Voz + música CC0 com ducking + efeitos CC0 (ver ../../sons/creditos.txt) → -14 LUFS
set -e; cd "$(dirname "$0")"; S=../../sons; D=60.4
FLASH="4.0 15.5 18.4 22.4 29.1 33.2 48.9 56.8"
in="-i assets/narracao_limpa.wav -stream_loop 1 -i $S/musica_upbeat.mp3"
f="[0]apad=whole_dur=$D,asplit=2[voz][sc];[1]atrim=0:$D,volume=0.30,afade=t=in:d=0.4,afade=t=out:st=$(echo "$D-2.2"|bc):d=2.2[mus];"
f="$f[mus][sc]sidechaincompress=threshold=0.03:ratio=6:attack=20:release=350[duck];"; n=2; mix="[voz][duck]"
add(){ in="$in -i $S/$1"; ms=$(python3 -c "print(max(0,int($2*1000)))"); f="$f[$n]adelay=$ms|$ms,volume=$3[e$n];"; mix="$mix[e$n]"; n=$((n+1)); }
for t in $FLASH; do add whoosh.mp3 $(python3 -c "print($t-0.35)") 0.55; done
add shutter.mp3 45.75 0.9; add twinkle.mp3 49.8 0.5; add twinkle.mp3 56.95 0.5
f="$f${mix}amix=inputs=$n:normalize=0:duration=first[mx]"
ffmpeg -nostdin -v error -y $in -filter_complex "$f" -map "[mx]" -ar 48000 -t $D tmp/mix.wav
J=$(ffmpeg -nostdin -i tmp/mix.wav -af loudnorm=I=-14:TP=-1:LRA=11:print_format=json -f null - 2>&1 | sed -n '/^{/,/^}/p')
g(){ echo "$J" | python3 -c "import json,sys;print(json.load(sys.stdin)['$1'])"; }
ffmpeg -nostdin -v error -y -i tmp/mix.wav -af "loudnorm=I=-14:TP=-1:LRA=11:measured_I=$(g input_i):measured_TP=$(g input_tp):measured_LRA=$(g input_lra):measured_thresh=$(g input_thresh):offset=$(g target_offset):linear=true" -ar 48000 tmp/mix14.wav
ffmpeg -nostdin -v error -y -i tmp/visual.mp4 -i tmp/mix14.wav -map 0:v -map 1:a -c:v copy -c:a aac -b:a 192k -shortest ../../renders/ceramica_v2.mp4
