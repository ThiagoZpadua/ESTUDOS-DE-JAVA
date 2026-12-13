# Gera os grupos de legenda palavra por palavra a partir do whisper (tmp/palavras_simples.json)
import json, html
w = json.load(open("tmp/palavras_simples.json"))
FIX = {"chegar": "chega", "queimar": "queima", "ver": "vê", "superaconchegante.": "super aconchegante."}
w = [(a, b, FIX.get(t, t)) for a, b, t in w]
grupos, g = [], []
for i, x in enumerate(w):
    g.append(x)
    if x[2][-1] in ".,!?" or len(g) == 4:
        grupos.append(g); g = []
if g: grupos.append(g)
out = []
for i, g in enumerate(grupos):
    ini = g[0][0]
    fim = grupos[i + 1][0][0] if i + 1 < len(grupos) else g[-1][1] + 0.6
    fim = min(fim, g[-1][1] + 0.8)
    out.append({"ini": round(ini, 2), "fim": round(fim, 2),
                "pal": [{"t": round(a, 2), "txt": (t if t.strip(".,!?") in ("Casa","Onça","Bauru") else t.lower()).rstrip(".,!?")} for a, b, t in g]})
json.dump(out, open("tmp/legenda.json", "w"), ensure_ascii=False)
h = []
for i, g in enumerate(out):
    spans = " ".join(f'<span class="w" id="l{i}w{j}">{html.escape(p["txt"])}</span>' for j, p in enumerate(g["pal"]))
    h.append(f'<div class="leg" id="l{i}">{spans}</div>')
open("tmp/legenda.html", "w").write("\n        ".join(h))
print(len(out), "grupos")
