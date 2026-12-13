# Monta a base sem som (1080x1920, 30 fps) seguindo a narração. Zoom lento alternado em cada plano.
import subprocess, json
B = "../../brutos/"
# (inicio_na_timeline, fim, arquivo, entrada_no_bruto, velocidade)
PLANOS = [
 (0.0, 1.9, "faixada", 0.3, 1), (1.9, 4.0, "Pecas_1", 0.3, 1), (4.0, 6.3, "Faixada_2", 0.5, 1),
 (6.3, 8.4, "Faixada_2", 2.8, 1), (8.4, 10.4, "Ambiente_1", 0.3, 1), (10.4, 12.5, "Ambiente_3", 0.3, 1),
 (12.5, 15.5, "Ambiente_2", 2.4, 1), (15.5, 18.4, "Pecas_1", 2.5, 1), (18.4, 22.4, "Pecas_5", 0.3, 1),
 (22.4, 24.6, "Pecas_2", 0.8, 1), (24.6, 29.1, "Pecas_4", 0.0, 0.96), (29.1, 33.2, "Pecas_3", 0.3, 1),
 (33.2, 35.6, "Pecas_5", 4.2, 1), (35.6, 37.8, "Pecas_6", 0.3, 1), (37.8, 40.5, "Friends_2", 8.0, 1.5),
 (40.5, 43.0, "Pecas_7", 0.3, 1), (43.0, 45.7, "Friends_2", 55.0, 1.5), (45.7, 48.1, "friends", 0.0, 1), (48.1, 48.9, "Friends_2", 95.0, 1),
 (48.9, 51.3, "Pecas_8", 0.0, 1), (51.3, 54.0, "Pecas_8", 3.0, 1), (54.0, 56.8, "Pecas_8", 12.5, 1),
 (56.8, 60.4, "Pecas_8", 6.0, 1),
]
# cartões dos layouts de papel (vídeo menor dentro do HyperFrames)
CARTOES = [("cartao_pecas", "Pecas_1", 3.0, 4.0), ("cartao_inspira", "Pecas_3", 1.0, 4.1)]
lst = open("tmp/lista.txt", "w")
for i, (a, b, f, s, v) in enumerate(PLANOS):
    d = b - a; n = round(d * 30); o = f"tmp/p{i:02d}.mp4"
    zin = i % 2 == 0
    z = f"'1+0.06*on/{n}'" if zin else f"'1.06-0.06*on/{n}'"
    vf = (f"setpts=PTS/{v},fps=30,scale=1080:1920:force_original_aspect_ratio=increase,crop=1080:1920,"
          f"zoompan=z={z}:x='iw/2-(iw/zoom/2)':y='ih/2-(ih/zoom/2)':d=1:s=1080x1920:fps=30,"
          "eq=saturation=1.08:contrast=1.03,colorbalance=rs=0.03:bs=-0.03,format=yuv420p")
    subprocess.run(["ffmpeg","-nostdin","-v","error","-y","-ss",str(s),"-i",B+f+".mp4","-an","-vf",vf,
                    "-frames:v",str(n),"-c:v","libx264","-crf","18","-preset","fast","-g","30",o],check=True)
    lst.write(f"file 'p{i:02d}.mp4'\n")
lst.close()
subprocess.run(["ffmpeg","-nostdin","-v","error","-y","-f","concat","-safe","0","-i","tmp/lista.txt","-c","copy","assets/base.mp4"],check=True)
for nome, f, s, d in CARTOES:
    subprocess.run(["ffmpeg","-nostdin","-v","error","-y","-ss",str(s),"-t",str(d),"-i",B+f+".mp4","-an","-vf",
                    "fps=30,scale=720:1280:force_original_aspect_ratio=increase,crop=720:1280,eq=saturation=1.08,format=yuv420p",
                    "-c:v","libx264","-crf","18","-g","30",f"assets/{nome}.mp4"],check=True)
print(subprocess.run(["ffprobe","-v","error","-show_entries","format=duration","-of","csv=p=0","assets/base.mp4"],capture_output=True,text=True).stdout)
