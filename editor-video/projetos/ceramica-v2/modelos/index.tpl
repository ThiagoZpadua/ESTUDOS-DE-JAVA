<!doctype html>
<html lang="pt-BR">
  <head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=1080, height=1920" />
    <script src="assets/gsap.min.js"></script>
    <style>
      @font-face { font-family: "Caveat"; src: url("assets/fonts/caveat-700.woff2") format("woff2"); font-weight: 700; }
      :root { --terracota: #c4501f; --creme: #fff4e6; --tinta: #2b1a12; --sol: #f6b93b; }
      * { margin: 0; padding: 0; box-sizing: border-box; }
      html, body { width: 1080px; height: 1920px; overflow: hidden; background: #000; }
      #root { width: 100%; height: 100%; position: relative; font-family: "Poppins"; }
      #base { position: absolute; left: 0; top: 0; width: 1080px; height: 1920px; object-fit: cover; }

      /* papel pontilhado */
      .papel { position: absolute; inset: 0; background-color: var(--creme);
        background-image: radial-gradient(circle, rgba(196,80,31,.38) 3px, transparent 3.5px); background-size: 54px 54px; }
      .cartao { position: absolute; object-fit: cover; border: 14px solid #fff; border-radius: 34px; box-shadow: 0 24px 60px rgba(43,26,18,.35); }
      #cartao1 { left: 90px; top: 400px; width: 430px; height: 765px; transform: rotate(-3deg); }
      #cartao2 { left: 330px; top: 530px; width: 420px; height: 668px; transform: rotate(2.5deg); }
      .mao { position: absolute; font-family: "Caveat"; font-weight: 700; color: var(--tinta); }
      #p1titulo { left: 0; right: 0; top: 270px; text-align: center; font-size: 110px; color: var(--terracota); }
      .item { right: 90px; font-size: 96px; transform: rotate(-4deg); }
      .item::before { content: "✓ "; color: var(--terracota); }
      #i1 { top: 600px; } #i2 { top: 780px; } #i3 { top: 960px; }
      #p2titulo { left: 0; right: 0; top: 310px; text-align: center; font-size: 104px; line-height: .95; }
      #p2titulo span { color: var(--terracota); display: block; font-size: 130px; }

      /* títulos manuscritos */
      #textos { position: absolute; inset: 0; }
      .tit { position: absolute; left: 100px; right: 100px; top: 520px; display: flex; flex-direction: column; align-items: center;
        font-family: "Caveat"; font-weight: 700; color: var(--creme); text-align: center; opacity: 0;
        text-shadow: 0 4px 18px rgba(43,26,18,.75), 0 0 2px rgba(43,26,18,.9); }
      .tit b { font-size: 172px; line-height: .9; letter-spacing: -0.01em; }
      .tit small { font-size: 92px; line-height: 1; color: var(--sol); }
      .tit.arco b { font-size: 180px; }

      /* legenda palavra por palavra */
      #legendas { position: absolute; inset: 0; }
      .leg { position: absolute; left: 120px; right: 120px; top: 1235px; text-align: center; -webkit-text-stroke: 10px rgba(43,26,18,.6); paint-order: stroke fill; opacity: 0;
        font-family: "Poppins"; font-weight: 600; font-size: 50px; line-height: 1.25; color: var(--creme);
        text-shadow: 0 2px 10px rgba(0,0,0,.85), 0 0 3px rgba(0,0,0,.9); }

      /* final */
      #final { position: absolute; left: 0; right: 0; top: 470px; display: flex; flex-direction: column; align-items: center; gap: 30px; opacity: 0; }
      #final .amei { font-family: "Caveat"; font-weight: 700; font-size: 220px; line-height: .9; color: var(--creme); background: rgba(43,26,18,.72); padding: 10px 60px 30px; border-radius: 48px; }
      #final .cta { background: var(--terracota); color: var(--creme); font-size: 54px; font-weight: 700; padding: 16px 44px 22px; border-radius: 999px; }

      .faixa { position: absolute; left: 80px; right: 80px; top: 1218px; height: 108px; border-radius: 30px; background: var(--tinta); }
      #flash { position: absolute; inset: 0; opacity: 0; pointer-events: none;
        background: radial-gradient(ellipse at 30% 40%, rgba(246,185,59,.95), rgba(196,80,31,.9) 55%, rgba(120,40,10,.85)); mix-blend-mode: screen; }
    </style>
  </head>
  <body>
    <div id="root" data-composition-id="main" data-start="0" data-duration="{{DUR}}" data-width="1080" data-height="1920">
      <video id="base" class="clip" src="assets/base.mp4" muted playsinline data-start="0" data-duration="{{DUR}}" data-track-index="0"></video>

      <div id="papel1" class="papel clip" data-start="18.4" data-duration="4" data-track-index="1" data-track-kind="graphics">
        <div id="p1titulo" class="mao">escolhe a peça</div>
        <div id="i1" class="mao item">caneca</div>
        <div id="i2" class="mao item">boleira</div>
        <div id="i3" class="mao item">pratos</div>
        <div class="faixa"></div>
      </div>
      <video id="cartao1" class="cartao clip" src="assets/cartao_pecas.mp4" muted playsinline data-start="18.4" data-duration="4" data-track-index="2"></video>

      <div id="papel2" class="papel clip" data-start="29.1" data-duration="4.1" data-track-index="1" data-track-kind="graphics">
        <div id="p2titulo" class="mao">caderno de<span>inspiração</span></div>
        <div class="faixa"></div>
      </div>
      <video id="cartao2" class="cartao clip" src="assets/cartao_inspira.mp4" muted playsinline data-start="29.1" data-duration="4.1" data-track-index="2"></video>

      <div id="textos" class="clip" data-start="0" data-duration="{{DUR}}" data-track-index="3" data-track-kind="graphics">
        {{TITULOS}}
        <div id="final"><div class="amei">amei!</div><div class="cta">salva pra ir também</div></div>
      </div>

      <div id="legendas" class="clip" data-start="0" data-duration="{{DUR}}" data-track-index="4" data-track-kind="captions">
        {{LEGENDAS}}
      </div>

      <div id="flashes" class="clip" data-start="0" data-duration="{{DUR}}" data-track-index="5" data-track-kind="graphics">
        <div id="flash"></div>
      </div>
    </div>
    <script>
      const tl = gsap.timeline({ paused: true });

      // título manuscrito: "escreve" da esquerda pra direita, leve balanço, sai rápido
      function escreve(sel, ini, fim) {
        tl.set(sel, { opacity: 1 }, ini);
        tl.fromTo(sel, { clipPath: "inset(0% 100% 0% 0%)", rotation: -6, scale: .92 },
                       { clipPath: "inset(0% 0% 0% 0%)", rotation: -3, scale: 1, duration: .45, ease: "power2.out" }, ini);
        tl.to(sel, { opacity: 0, scale: 1.08, duration: .2, ease: "power2.in" }, fim - .22);
      }
      {{JS_TIT}}

      // papel 1: itens aparecem na fala
      tl.fromTo("#p1titulo", { opacity: 0, y: -30 }, { opacity: 1, y: 0, duration: .35, ease: "power2.out" }, 18.5);
      [["#i1", 18.7], ["#i2", 19.4], ["#i3", 20.0]].forEach(([s, t]) =>
        tl.fromTo(s, { opacity: 0, x: 60 }, { opacity: 1, x: 0, duration: .3, ease: "back.out(2)" }, t));
      // papel 2: título entra junto
      tl.fromTo("#p2titulo", { opacity: 0, y: -30 }, { opacity: 1, y: 0, duration: .35, ease: "power2.out" }, 29.2);

      // legendas
      {{JS_LEG}}

      // final
      tl.fromTo("#final", { opacity: 0 }, { opacity: 1, duration: .01 }, 56.95);
      tl.fromTo("#final .amei", { clipPath: "inset(0% 100% 0% 0%)", rotation: -6 }, { clipPath: "inset(0% 0% 0% 0%)", rotation: -3, duration: .5, ease: "power2.out" }, 56.95);
      tl.fromTo("#final .cta", { opacity: 0, y: 40 }, { opacity: 1, y: 0, duration: .4, ease: "back.out(1.7)" }, 57.6);
      tl.to("#final .cta", { scale: 1.06, duration: .25, yoyo: true, repeat: 3, ease: "sine.inOut" }, 58.4);

      // flashes de luz nas trocas de bloco
      {{JS_FLASH}}

      window.__timelines["main"] = tl;
      tl.seek(0);
    </script>
  </body>
</html>
