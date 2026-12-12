#!/bin/bash
# Mixa música + efeitos (todos CC0, ver ../../sons/creditos.txt) e normaliza em -14 LUFS
set -e; cd "$(dirname "$0")"; S=../../sons
W="0.45 5.9 12.1 17.7 20.3 22.5 28.75"   # whoosh nas entradas de texto
inputs="-i $S/musica_upbeat.mp3"; f="[0]atrim=0:39.4,afade=t=in:d=0.3,afade=t=out:st=37.4:d=2,volume=0.55[m];"; n=1; mix="[m]"
for t in $W; do inputs="$inputs -i $S/whoosh.mp3"; ms=$(python3 -c "print(int($t*1000-150))"); f="$f[$n]adelay=$ms|$ms,volume=0.9[a$n];"; mix="$mix[a$n]"; n=$((n+1)); done
inputs="$inputs -i $S/shutter.mp3"; f="$f[$n]adelay=31100|31100,volume=1.2[a$n];"; mix="$mix[a$n]"; n=$((n+1))
inputs="$inputs -i $S/twinkle.mp3"; f="$f[$n]adelay=35150|35150,volume=0.8[a$n];"; mix="$mix[a$n]"; n=$((n+1))
f="$f${mix}amix=inputs=$n:normalize=0:duration=first[mx]"
ffmpeg -nostdin -v error -y $inputs -filter_complex "$f" -map "[mx]" -ar 48000 tmp/mix.wav
J=$(ffmpeg -nostdin -i tmp/mix.wav -af loudnorm=I=-14:TP=-1:LRA=11:print_format=json -f null - 2>&1 | sed -n '/^{/,/^}/p')
g(){ echo "$J" | python3 -c "import json,sys;print(json.load(sys.stdin)['$1'])"; }
ffmpeg -nostdin -v error -y -i tmp/mix.wav -af "loudnorm=I=-14:TP=-1:LRA=11:measured_I=$(g input_i):measured_TP=$(g input_tp):measured_LRA=$(g input_lra):measured_thresh=$(g input_thresh):offset=$(g target_offset):linear=true" -ar 48000 tmp/mix14.wav
ffmpeg -nostdin -v error -y -i tmp/visual.mp4 -i tmp/mix14.wav -map 0:v -map 1:a -c:v copy -c:a aac -b:a 192k -shortest ../../renders/ceramica_v1.mp4
