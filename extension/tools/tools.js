// The panel over the site: a menu and its tools, each with its own address so that going back works.
"use strict";
(() => {
  if (U.root) return;
  const { h } = U;
  const CSS = `
    :host { all: initial; position: fixed; inset: 0; z-index: 2147482000; display: block; color-scheme: dark; }
    :host([hidden]) { display: none; }
    *, *::before { box-sizing: border-box; }
    [hidden] { display: none !important; }
    .all { height: 100%; display: flex; flex-direction: column; background: #14181c; color: #9ab; font: 15px/1.45 Graphik-Regular-Web, system-ui, sans-serif; }
    h1, h2, h3, p { margin: 0; font-weight: 400; } b, h1, h2, .strong { color: #fff; font-family: Graphik-Semibold-Web, system-ui, sans-serif; font-weight: 600; }
    button, input, select { font: inherit; color: inherit; } button { cursor: pointer; } a { color: inherit; text-decoration: none; }
    :focus-visible { outline: 2px solid #40bcf4; outline-offset: 2px; }
    .soft { color: #def; } .green { color: #00e054; } .orange { color: #ff9933; } .center { text-align: center; justify-content: center; }
    .top { flex: none; display: flex; align-items: center; gap: 8px; height: 58px; padding: 0 12px; background: #1b2128; border-bottom: 1px solid #2c3440; }
    .top h1 { flex: 1; font-size: 19px; overflow: hidden; text-overflow: ellipsis; white-space: nowrap; }
    .top button, .x { flex: none; width: 42px; height: 42px; border: 0; border-radius: 50%; background: none; font-size: 24px; line-height: 1; color: #9ab; }
    .top button:hover, .x:hover { background: #2c3440; color: #fff; }
    .body { flex: 1; min-height: 0; overflow: auto; }
    .page { max-width: 900px; margin: 0 auto; padding: 22px 20px 60px; } .narrow { max-width: 720px; }
    .note { white-space: pre-line; } .page > .note { padding: 18px 0 14px; }
    .section { margin: 26px 0 14px; padding-bottom: 8px; border-bottom: 1px solid #456; font-size: 12px; letter-spacing: .08em; text-transform: uppercase; }

    .menu { display: grid; gap: 12px; max-width: 720px; margin: 0 auto; padding: 32px 20px; }
    .menu a { display: flex; align-items: center; gap: 20px; padding: 22px; border-radius: 8px; background: #2c3440; } .menu a:hover { background: #37424f; }
    .menu svg { flex: none; width: 70px; height: 60px; } .menu b { display: block; margin-bottom: 4px; font-size: 18px; } .menu i { margin-left: auto; font: 26px system-ui; }

    .chips { display: flex; flex-wrap: wrap; gap: 8px; }
    .chip { min-height: 36px; padding: 7px 15px; border: 0; border-radius: 18px; background: #2c3440; color: #fff; font-size: 14px; line-height: 1.5; white-space: pre; max-width: 100%; overflow: hidden; text-overflow: ellipsis; }
    .chip:hover { background: #3d4a59; } .chip.on { background: #00e054; color: #14181c; } .chip.bad { background: #a32f37; } .chip.add { background: #00ac1c; }
    select.chip { padding-right: 8px; } select.chip option { background: #2c3440; color: #fff; }
    .button { display: inline-flex; align-items: center; justify-content: center; min-height: 42px; padding: 8px 18px; border: 0; border-radius: 4px; background: #456; color: #fff; font-weight: 600; }
    .button:hover { background: #567; } .button.main { background: #00ac1c; } .button.main:hover { background: #009d1a; } .button.set { color: #00e054; }
    .button.big { display: flex; width: min(360px, 100%); min-height: 50px; margin: 18px auto 0; font-size: 16px; } .button.wide { grid-column: 1 / -1; }
    .row { display: flex; flex-wrap: wrap; gap: 10px; } .row > .button { flex: 1; } .row > input { flex: 3; }
    input[type=search], input[type=time] { width: 100%; min-height: 46px; padding: 8px 14px; border: 0; border-radius: 4px; background: #2c3440; color: #fff; font-size: 16px; }
    input::placeholder { color: #9ab; opacity: 1; }

    .panel { display: grid; gap: 14px; } .summary { text-align: center; color: #00e054; }
    .reel { position: relative; overflow: hidden; margin-top: 20px; } .reel .poster { position: absolute; left: 0; top: 0; transform-origin: center; will-change: transform; }
    .reel .won { box-shadow: 0 0 0 4px #00e054; } .roulette > .chips { margin-top: 18px; }
    .poster { position: relative; display: block; aspect-ratio: 2/3; width: 100%; padding: 0; border: 0; border-radius: 5px; background: #2c3440; overflow: hidden; box-shadow: 0 0 0 1px #def3; }
    a.poster:hover, button.poster:hover { box-shadow: 0 0 0 3px #00e054; }
    .poster span { position: absolute; inset: 0; display: grid; place-items: center; padding: 6px; text-align: center; font-size: 12px; line-height: 1.25; color: #9ab; overflow: hidden; }
    .poster img { position: absolute; inset: 0; width: 100%; height: 100%; object-fit: cover; opacity: 0; } .poster img.here { opacity: 1; }
    .films { display: grid; grid-template-columns: repeat(auto-fill, minmax(min(380px, 100%), 1fr)); gap: 14px; margin-top: 22px; } .narrow .films { grid-template-columns: 1fr; }
    .film { display: flex; gap: 16px; padding: 14px; border-radius: 8px; background: #1f262e; } .film .poster { flex: none; align-self: flex-start; width: 96px; }
    .words { min-width: 0; display: grid; gap: 4px; align-content: start; font-size: 14px; } .words b { font-size: 18px; line-height: 1.25; }
    .go { justify-self: start; margin-top: 4px; color: #00e054; } .go:hover { text-decoration: underline; }

    .person { display: flex; align-items: center; border-radius: 6px; } .person:hover { background: #1f262e; }
    .person > a { flex: 1; min-width: 0; display: flex; align-items: center; gap: 14px; padding: 9px 8px; } .person b { display: block; font-size: 16px; } .person small { font-size: 13px; }
    .arrow { width: 42px; text-align: center; font: 24px system-ui; }
    .photo { position: relative; flex: none; display: grid; place-items: center; width: 52px; height: 52px; border-radius: 50%; background: #456; color: #def; font-weight: 600; font-size: 17px; overflow: hidden; }
    .photo img { position: absolute; inset: 0; width: 100%; height: 100%; object-fit: cover; }
    .waiting { display: grid; justify-items: center; gap: 18px; padding: 70px 20px; text-align: center; }
    .who { display: grid; justify-items: center; gap: 8px; text-align: center; } .who .photo { width: 88px; height: 88px; font-size: 30px; } .who h2, .after h2 { font-size: 27px; line-height: 1.2; } .who .chips { margin-top: 10px; }
    .trail { position: relative; padding-bottom: 46px; } .ink { position: absolute; inset: 0; width: 100%; height: 100%; pointer-events: none; }
    .ink path { fill: none; stroke-linecap: round; stroke-linejoin: round; } .ink .walked, .ink .ahead { stroke-width: 3; stroke-dasharray: 7 8; } .ink .walked { stroke: #00e054; } .ink .ahead { stroke: #567; } .ink .doodle { stroke: #34404d; stroke-width: 1.8; }
    .start, .end { display: block; margin: 20px auto 0; width: 10px; height: 10px; } .end { width: 72px; height: 64px; margin: 60px auto 10px; }
    .part { position: relative; width: fit-content; margin: 50px auto 0; padding: 9px 18px; border-radius: 20px; background: #2c3440; box-shadow: 0 0 0 5px #14181c; color: #def; font-size: 12px; letter-spacing: .08em; text-transform: uppercase; } .part.gold { color: #ff9933; } .start + .part { margin-top: 28px; }
    .purpose { position: relative; width: fit-content; max-width: 84%; margin: 0 auto; padding: 8px 10px; background: #14181c; text-align: center; font-size: 14px; }
    .stop { position: relative; display: flex; align-items: center; gap: 24px; margin-top: 66px; padding: 0 6%; } .purpose + .stop { margin-top: 44px; } .stop.right { flex-direction: row-reverse; }
    .stop .picture { position: relative; flex: none; width: clamp(104px, 22%, 140px); } .stop .words { flex: 1; } .stop .words b { font-size: 20px; } .why { line-height: 1.45; }
    .number { position: absolute; top: -12px; left: -12px; width: 34px; height: 34px; border: 2px solid #14181c; border-radius: 50%; background: #456; color: #fff; font-weight: 600; line-height: 30px; text-align: center; } .right .number { left: auto; right: -12px; }
    .gold .poster { box-shadow: 0 0 0 3px #ff8000; } .gold .number { background: #ff8000; color: #14181c; } .here .poster { box-shadow: 0 0 0 3px #00e054; } .here .number, .seen .number { background: #00e054; color: #14181c; }
    .after { padding-top: 26px; } .after h2 { text-align: center; }

    .map { height: 100%; display: flex; flex-direction: column; } .map-top { flex: none; display: flex; gap: 12px 24px; align-items: flex-start; justify-content: space-between; flex-wrap: wrap; padding: 12px 16px; } .map-rows { display: grid; gap: 8px; flex: 1 1 560px; }
    .map-body { flex: 1; min-height: 0; display: flex; } .map-canvas { position: relative; flex: 1; min-width: 0; } canvas { position: absolute; inset: 0; width: 100%; height: 100%; touch-action: none; cursor: grab; }
    .zoom { position: absolute; right: 14px; bottom: 14px; display: grid; gap: 6px; } .zoom button { width: 40px; height: 40px; border: 0; border-radius: 6px; background: #2c3440ee; color: #fff; font-size: 22px; } .zoom button:hover { background: #456; }
    .map-panel { flex: none; width: 320px; overflow: auto; padding: 18px; background: #1b2128; display: grid; gap: 8px; align-content: start; } .map-panel h3 { color: #fff; font-size: 18px; font-weight: 600; line-height: 1.25; }
    .map-panel .button { justify-self: start; } .strip { display: grid; grid-template-columns: repeat(3, 1fr); gap: 9px; margin-top: 8px; } .card-top { display: flex; justify-content: space-between; } .card-top .poster { width: 150px; margin-bottom: 8px; cursor: default; }

    dialog { width: min(620px, calc(100vw - 32px)); max-height: min(780px, calc(100vh - 32px)); padding: 0 22px 20px; border: 0; border-radius: 10px; background: #14181c; color: #9ab; font: 15px/1.45 Graphik-Regular-Web, system-ui, sans-serif; box-shadow: 0 0 0 1px #2c3440, 0 20px 60px #000c; }
    dialog[open] { display: flex; flex-direction: column; } dialog::backdrop { background: #0b0e11c9; } .bar { flex: none; display: flex; align-items: center; justify-content: space-between; padding: 14px 0 10px; } .bar h2 { font-size: 19px; }
    .scroll, .results { min-height: 0; overflow: auto; } dialog .note { flex: none; padding: 12px 0; } dialog .film { margin-bottom: 10px; } dialog .section:first-child { margin-top: 4px; } .foot { flex: none; padding-top: 16px; }
    .result { display: block; width: 100%; padding: 11px 10px; border: 0; border-radius: 5px; background: none; text-align: left; } .result:hover { background: #2c3440; } .result b { display: block; font-size: 16px; }
    .clocks { display: flex; gap: 12px; margin-bottom: 16px; } .clocks label { flex: 1; display: grid; gap: 8px; justify-items: start; align-content: start; } .clocks input { font-size: 24px; } .big-note { padding: 22px 0 4px; text-align: center; color: #fff; font-size: 18px; }
    @media (max-width: 760px) { .map-body { flex-direction: column; } .map-panel { width: auto; max-height: 42%; } .stop { padding: 0; gap: 18px; } .strip { grid-template-columns: repeat(5, 1fr); } }
  `;
  const CELLS = "01102201112220131224201322200010200".split("").map((k, i) => (k > 0 ? `<rect x="${7 + 6 * (i % 7)}" y="${3 + 8.6 * Math.floor(i / 7)}" width="5" height="7.5" rx="1" fill="${["", "#2b6f8f", "#1f7d45", "#ff8000", "#00e054"][k]}"/>` : "")).join("");
  const TOOLS = {
    "que-vemos": ["¿Qué vemos?", "De tu watchlist, en grupo o recomendadas para ti. Gira la ruleta o mira la lista.", () => new U.Choose(),
      [["#ff8000", -18], ["#40bcf4", 18], ["#00e054", 0]].map(([c, a]) => `<rect x="16" y="6" width="24" height="36" rx="4" fill="${c}" transform="rotate(${a} 28 52)"/>`).join("") + '<text x="28" y="32.5" font-size="24" font-weight="700" font-family="system-ui" text-anchor="middle" fill="#14181c">?</text>'],
    mapa: ["Mapa de películas", "Explora más de 12.000 películas por mood, género, época y zona del mundo.", () => new U.Map(), CELLS],
    directores: ["Rutas de directores", "Elige un director y sigue el mapa para conocerlo.", () => new U.Routes(),
      '<rect x="6" y="3" width="14" height="21" rx="2.5" fill="#00e054"/><rect x="36" y="12" width="14" height="21" rx="2.5" fill="#40bcf4"/><path d="M23 8C32 4 42 4 43 9M43 37C42 45 32 42 25 39" fill="none" stroke="#9ab" stroke-width="2.4" stroke-linecap="round" stroke-dasharray="2.5 4.5"/><path d="M9 33l9 9M18 33l-9 9" stroke="#ff8000" stroke-width="3.8" stroke-linecap="round"/>'],
  };

  const host = h("div", { id: "lbxu", hidden: true });
  U.root = host.attachShadow({ mode: "open" });
  const title = h("h1"), body = h("main", { class: "body" }), pages = {};
  let page = null, steps = 0, restore = null, at = "";
  const back = h("button", { type: "button", "aria-label": "Volver", onclick: () => {
    if (steps > 0) {
      steps -= 2; // Going back counts as a step too.
      history.back();
    } else location.hash = location.hash.split("/").length > 2 ? location.hash.replace(/\/[^/]*$/, "") : "#utilidades";
  } }, "‹");
  const close = () => {
    history.pushState(null, "", location.pathname + location.search);
    go();
  };
  U.title = (text) => { title.textContent = text; };
  U.root.append(h("style", {}, CSS), h("div", { class: "all", role: "dialog", "aria-modal": "true", "aria-label": "Utilidades" },
    h("header", { class: "top" }, back, title, h("button", { type: "button", "aria-label": "Cerrar las utilidades", title: "Volver a Letterboxd", onclick: close }, "×")), body));
  body.addEventListener("scroll", () => page?.scrolled?.(body.scrollTop), { passive: true });
  host.addEventListener("keydown", (e) => {
    e.stopPropagation(); // The site has shortcuts of its own.
    if (e.key === "Escape" && !U.root.querySelector("dialog[open]")) close();
  });

  const drawing = (inside) => {
    const doc = new DOMParser().parseFromString(`<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 56 48" aria-hidden="true">${inside}</svg>`, "image/svg+xml");
    return document.importNode(doc.documentElement, true);
  };
  const menu = h("nav", { class: "menu" }, Object.entries(TOOLS).map(([id, [name, detail, , picture]]) =>
    h("a", { href: "#utilidades/" + id }, drawing(picture), h("span", {}, h("b", {}, name), detail), h("i", { "aria-hidden": "true" }, "›"))));

  function go() {
    if (location.hash === at && !host.hidden) return; // Going somewhere is told twice.
    at = location.hash;
    const [top, id, ...rest] = location.hash.slice(1).split("/");
    if (top !== "utilidades") {
      host.hidden = true;
      steps = 0;
      if (restore) restore();
      restore = null;
      U.root.querySelectorAll("dialog").forEach((d) => d.close());
      return;
    }
    if (host.hidden) {
      const style = document.documentElement.style, old = style.overflow;
      style.overflow = "hidden"; // Only the panel scrolls.
      restore = () => { style.overflow = old; };
      host.hidden = false;
    } else steps++;
    if (!host.isConnected) document.body.append(host);
    const tool = Object.hasOwn(TOOLS, id || "") && TOOLS[id];
    back.hidden = !tool;
    U.title(tool ? tool[0] : "Utilidades");
    page = tool ? (pages[id] ??= tool[2]()) : null;
    const view = tool ? page.view : menu;
    if (body.firstChild !== view) body.replaceChildren(view);
    page?.shown(rest.map(decodeURIComponent));
  }
  const ready = Promise.all([U.ready, U.openAtlas().catch((e) => console.error("Mapa:", e))]);
  addEventListener("lbxu-go", () => ready.then(go));
})();
