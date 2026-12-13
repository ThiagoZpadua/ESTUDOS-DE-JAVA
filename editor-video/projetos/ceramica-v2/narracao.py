# Limpa a narração: remove travadas (manual) e encurta pausas (>0,25 s) para ~0,15 s.
import subprocess, re, json
SRC = "../../brutos/narracao.m4a"
TRAVADAS = [(40.32, 41.85, "pausa longa + ruído antes de 'Você escolhe a tinta'"),
            (57.35, 57.95, "'e logo...' repetido antes de 'e daqui'")]
out = subprocess.run(["ffmpeg","-i",SRC,"-af","silencedetect=n=-33dB:d=0.25","-f","null","-"],capture_output=True,text=True).stderr
st = [float(x) for x in re.findall(r"silence_start: ([\d.]+)", out)]
en = [float(x) for x in re.findall(r"silence_end: ([\d.]+)", out)]
dur = float(subprocess.run(["ffprobe","-v","error","-show_entries","format=duration","-of","csv=p=0",SRC],capture_output=True,text=True).stdout)
cuts = [(a, b) for a, b, _ in TRAVADAS]
for a, b in zip(st, en):
    if a < 0.05: cuts.append((0, max(0, b - 0.08))); continue
    if b - a > 0.25: cuts.append((a + 0.075, b - 0.075))
cuts.sort(); merged = []
for a, b in cuts:
    if merged and a <= merged[-1][1]: merged[-1] = (merged[-1][0], max(b, merged[-1][1]))
    else: merged.append((a, b))
keep, t = [], 0.0
for a, b in merged:
    if a > t: keep.append((t, a))
    t = b
if t < dur: keep.append((t, dur))
json.dump(keep, open("tmp/keep.json", "w"))
parts = "".join(f"[0]atrim={a:.3f}:{b:.3f},asetpts=PTS-STARTPTS,afade=t=in:d=0.01,afade=t=out:st={b-a-0.012:.3f}:d=0.012[k{i}];" for i, (a, b) in enumerate(keep))
f = parts + "".join(f"[k{i}]" for i in range(len(keep))) + f"concat=n={len(keep)}:v=0:a=1[c];"
# melhora: corta grave, tira ruído, limpa embolado, dá presença, comprime, tira chiado do S
f += "[c]highpass=f=85,afftdn=nr=12:nf=-42,equalizer=f=280:t=q:w=1.2:g=-3,equalizer=f=3500:t=q:w=1:g=3,equalizer=f=9000:t=h:w=2000:g=2,deesser=i=0.4,acompressor=threshold=-22dB:ratio=3:attack=8:release=120:makeup=4,alimiter=limit=0.89,pan=stereo|c0=c0|c1=c0[o]"
subprocess.run(["ffmpeg","-v","error","-y","-i",SRC,"-filter_complex",f,"-map","[o]","-ar","48000","assets/narracao_limpa.wav"],check=True)
print("trechos:", len(keep), "duração final: %.2f s (antes %.2f s)" % (sum(b - a for a, b in keep), dur))
