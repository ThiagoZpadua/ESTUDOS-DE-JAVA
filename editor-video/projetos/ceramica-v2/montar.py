# Gera index.html (HyperFrames) a partir das legendas e da lista de títulos
import json
leg = json.load(open("tmp/legenda.json")); leg_html = open("tmp/legenda.html").read()
DUR = 60.4
# títulos manuscritos: (id, inicio, fim, html, classe extra)
TIT = [
 ("t1", 1.95, 3.95, '<small>suas próprias</small><b>cerâmicas</b>', ""),
 ("t2", 4.4, 6.25, '<b>Casa da Onça</b><small>bauru</small>', ""),
 ("t3", 8.6, 10.35, '<b>encantada</b>', "arco"),
 ("t4", 13.85, 15.4, '<small>super</small><b>aconchegante</b>', ""),
 ("t6", 25.8, 28.95, '<b>passo a passo</b>', ""),
 ("t8", 41.6, 42.95, '<b>rabisco</b><small>com lápis</small>', "arco"),
 ("t9", 47.9, 48.85, '<small>boa</small><b>companhia</b>', ""),
 ("t10", 49.8, 51.25, '<b>resultado</b>', ""),
 ("t11", 52.9, 53.95, '<b>15 dias</b><small>depois da queima</small>', ""),
]
FLASH = [4.0, 15.5, 18.4, 22.4, 29.1, 33.2, 48.9, 56.8]
tit_html = "\n        ".join(f'<div id="{i}" class="tit {c}">{h}</div>' for i, a, b, h, c in TIT)
js_tit = "\n      ".join(f'escreve("#{i}", {a}, {b});' for i, a, b, h, c in TIT)
js_leg = []
for i, g in enumerate(leg):
    js_leg.append(f'tl.set("#l{i}", {{opacity: 1}}, {g["ini"]}); tl.set("#l{i}", {{opacity: 0}}, {g["fim"]});')
    for j, p in enumerate(g["pal"]):
        js_leg.append(f'tl.fromTo("#l{i}w{j}", {{opacity: .35, color: "#fff4e6"}}, {{opacity: 1, color: "#f6b93b", duration: .08}}, {p["t"]}); tl.to("#l{i}w{j}", {{color: "#fff4e6", duration: .15}}, {p["t"]+0.35});')
js_flash = 'tl.set("#flash", {opacity: 0}, 0);\n      ' + "\n      ".join(f'tl.to("#flash", {{opacity: .85, duration: .12, ease: "power2.in"}}, {t-0.12}); tl.to("#flash", {{opacity: 0, duration: .28, ease: "power2.out"}}, {t});' for t in FLASH)
tpl = open("modelos/index.tpl").read()
out = (tpl.replace("{{DUR}}", str(DUR)).replace("{{TITULOS}}", tit_html).replace("{{LEGENDAS}}", leg_html)
          .replace("{{JS_TIT}}", js_tit).replace("{{JS_LEG}}", "\n      ".join(js_leg)).replace("{{JS_FLASH}}", js_flash))
open("index.html", "w").write(out); print("ok")
