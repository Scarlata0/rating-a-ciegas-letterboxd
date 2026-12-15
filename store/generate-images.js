const { chromium } = require('playwright');
const fs = require('fs');
const path = require('path');
const EXT = path.join(__dirname, '..', 'extension');
const OUT = path.join(__dirname, 'images');
const css = fs.readFileSync(path.join(EXT, 'content.css'), 'utf8');
const popupCss = fs.readFileSync(path.join(EXT, 'popup.css'), 'utf8').replace(/body\s*\{/, '.popup {');
const icon = 'data:image/png;base64,' + fs.readFileSync(path.join(OUT, 'icono-300.png')).toString('base64');
const msg = (l) => Object.fromEntries(Object.entries(JSON.parse(fs.readFileSync(path.join(EXT, `_locales/${l}/messages.json`), 'utf8'))).map(([k, v]) => [k, v.message]));

const COPY = {
  es: {
    s1: ['La nota, oculta', 'hasta que veas la película.', 'Entra en cualquier ficha sin que la media de la gente te condicione.'],
    s2: ['Desvélala solo', 'si de verdad quieres.', 'Como un aviso de spoiler: un clic y una confirmación.'],
    s3: ['Regístrala y aparece', 'sola.', 'En cuanto la marcas como vista, la puntuación se desbloquea.'],
    s4: ['Tú decides', 'qué se oculta.', 'También las estrellas de las reseñas, y si recordar lo que ya desvelaste.'],
    ratings: 'Puntuaciones', watched: 'Vista', film: 'Película de ejemplo', tag: 'Sin spoilers de nota',
  },
  en: {
    s1: ['The rating stays hidden', 'until you watch the film.', 'Open any film page without the crowd\'s average shaping your view.'],
    s2: ['Reveal it only', 'if you really want to.', 'Just like a spoiler warning: one click and a confirmation.'],
    s3: ['Log it and the rating', 'shows up.', 'As soon as you mark the film as watched, the rating unlocks.'],
    s4: ['You choose', 'what stays hidden.', 'Review stars too, and whether to remember what you revealed.'],
    ratings: 'Ratings', watched: 'Watched', film: 'Sample film', tag: 'No rating spoilers',
  },
};

const base = `
  @import url('https://fonts.googleapis.com/css2?family=Inter:wght@400;600;700;800&display=swap');
  *{box-sizing:border-box} html,body{margin:0}
  body{font-family:Inter,system-ui,sans-serif;background:radial-gradient(1200px 700px at 85% 20%,#24303c 0%,#14181c 60%);color:#def;overflow:hidden}
  ${css}
  .lbxr-gate{font-size:15px;padding:22px 18px}
  .lbxr-gate .lbxr-title{font-size:17px}
  .lbxr-gate button{font-size:14px;padding:9px 16px}
  .copy{position:absolute;left:84px;top:50%;transform:translateY(-50%);width:430px}
  .copy img{width:72px;height:72px;margin-bottom:28px}
  .copy h1{margin:0;font-size:44px;line-height:1.1;font-weight:800;letter-spacing:-.02em;color:#fff}
  .copy h1 span{color:#00c030;display:block}
  .copy p{margin:22px 0 0;font-size:19px;line-height:1.5;color:#9ab}
  .stage{position:absolute;right:70px;top:50%;transform:translateY(-50%);width:640px}
  .card{background:#1b2127;border:1px solid #2c3640;border-radius:14px;box-shadow:0 30px 80px rgba(0,0,0,.45);padding:28px;display:flex;gap:26px}
  .poster{width:170px;height:255px;border-radius:6px;flex:none;background:linear-gradient(160deg,#3d5a6c,#1d2b36 55%,#402a3a);position:relative;overflow:hidden}
  .poster:after{content:"";position:absolute;left:22px;right:22px;bottom:26px;height:10px;border-radius:5px;background:rgba(255,255,255,.35)}
  .main{flex:1;min-width:0}
  .t{font-size:26px;font-weight:700;color:#fff;margin:4px 0 6px}
  .sk{height:9px;border-radius:5px;background:#2c3640;margin:10px 0}
  .side{margin-top:22px}
  .hdr{display:flex;justify-content:space-between;align-items:center;border-bottom:1px solid #2c3640;padding-bottom:7px;font-size:12px;letter-spacing:.12em;text-transform:uppercase;color:#9ab}
  .badge{display:inline-flex;align-items:center;gap:6px;font-size:13px;color:#00c030;letter-spacing:0;text-transform:none;font-weight:600}
  .histo{display:flex;align-items:flex-end;gap:5px;height:90px;padding:14px 6px 0}
  .histo i{flex:1;background:#456;border-radius:2px 2px 0 0}
  .avg{font-size:30px;color:#9ab;margin-left:14px;font-weight:600}
  .cursor{position:absolute;width:26px;height:26px}
  .popup-wrap{display:flex;justify-content:center}
  .popup{width:360px;margin:0;padding:20px 22px;border:1px solid #2c3640;border-radius:12px;box-shadow:0 30px 80px rgba(0,0,0,.45);font-size:15px}
  ${popupCss.replace(/\bh1\b/g,'.popup h1').replace(/^\.lead/m,'.popup .lead').replace(/^\.opt/gm,'.popup .opt').replace(/^\.row/m,'.popup .row').replace(/^button/gm,'.popup button').replace(/^\.muted/m,'.popup .muted').replace(/^\.small/m,'.popup .small')}
  .popup{width:380px;font-size:15px;zoom:1.4}.popup h1{font-size:18px}
`;

const filmCard = (c, sideInner) => `
  <div class="card"><div class="poster"></div><div class="main">
    <div class="t">${c.film}</div>
    <div class="sk" style="width:55%"></div><div class="sk" style="width:92%"></div><div class="sk" style="width:80%"></div>
    <div class="side">${sideInner}</div>
  </div></div>`;

const gate = (m, step) => `<div class="lbxr-gate" data-step="${step}">
  <div class="lbxr-ask"><p class="lbxr-title">${m.gateTitle}</p><p class="lbxr-text">${m.gateText}</p><div class="lbxr-actions"><button class="lbxr-primary">${m.gateShow}</button></div></div>
  <div class="lbxr-confirm"><p class="lbxr-title">${m.confirmTitle}</p><p class="lbxr-text">${m.confirmText}</p><div class="lbxr-actions"><button class="lbxr-primary">${m.confirmYes}</button><button class="lbxr-secondary">${m.confirmNo}</button></div></div></div>`;

const eye = `<svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.4"><path d="M1 12s4-7 11-7 11 7 11 7-4 7-11 7S1 12 1 12z"/><circle cx="12" cy="12" r="3"/></svg>`;
const histo = () => { const v=[2,3,2,6,9,18,30,46,38,22]; return `<div style="display:flex;align-items:flex-end"><div class="histo" style="flex:1">${v.map(x=>`<i style="height:${x*1.9}%"></i>`).join('')}</div><div class="avg">4.2</div></div>`; };

const copy = (s) => `<div class="copy"><img src="${icon}"><h1>${s[0]}<span>${s[1]}</span></h1><p>${s[2]}</p></div>`;

function popupHtml(m) {
  return `<div class="popup-wrap"><div class="popup">
    <h1>${m.extShortName}</h1><p class="lead">${m.popupLead}</p>
    <label class="opt"><input type="checkbox" checked><span>${m.optReviewStars}</span></label>
    <label class="opt"><input type="checkbox"><span>${m.optRemember}</span></label>
    <div class="row"><button>${m.relock}</button></div>
    <p class="muted small">${m.disclaimer}</p></div></div>`;
}

(async () => {
  const browser = await chromium.launch();
  const page = await browser.newPage({ viewport: { width: 1280, height: 800 }, deviceScaleFactor: 1 });
  for (const lang of ['es', 'en']) {
    const m = msg(lang), c = COPY[lang];
    const hdr = (extra='') => `<div class="hdr"><span>${c.ratings}</span>${extra}</div>`;
    const shots = [
      [copy(c.s1), filmCard(c, hdr() + gate(m, 'ask'))],
      [copy(c.s2), filmCard(c, hdr() + gate(m, 'confirm'))],
      [copy(c.s3), filmCard(c, hdr(`<span class="badge">${eye} ${c.watched}</span>`) + histo())],
      [copy(c.s4), popupHtml(m)],
    ];
    for (let i = 0; i < shots.length; i++) {
      const [left, right] = shots[i];
      await page.setContent(`<!doctype html><html lang="${lang}"><head><meta charset="utf-8"><style>${base}</style></head><body><div style="position:relative;width:1280px;height:800px">${left}<div class="stage">${right}</div></div></body></html>`, { waitUntil: 'networkidle' });
      await page.screenshot({ path: path.join(OUT, `captura-${lang}-${i + 1}.png`) });
    }
  }
  // Promo images (no text-heavy, locale neutral)
  const promo = (w, h, big) => `<!doctype html><html><head><meta charset="utf-8"><style>${base}
    body{width:${w}px;height:${h}px;background:radial-gradient(${w}px ${h}px at 80% 10%,#26323e 0%,#14181c 70%)}
    .wrap{position:absolute;inset:0;display:flex;align-items:center;justify-content:center;gap:${big?60:22}px}
    .wrap img{width:${big?220:110}px;height:${big?220:110}px}
    .name{font-size:${big?64:30}px;font-weight:800;color:#fff;letter-spacing:-.02em;line-height:1.05}
    .name span{display:block;color:#00c030;font-size:${big?34:17}px;font-weight:600;letter-spacing:0;margin-top:${big?14:8}px}
    .stars{font-size:${big?40:20}px;letter-spacing:.15em;color:#456;margin-top:${big?20:10}px;filter:blur(${big?3:1.6}px)}
  </style></head><body><div class="wrap"><img src="${icon}"><div class="name">Blind Rating<span>for Letterboxd</span><div class="stars">★★★★½</div></div></div></body></html>`;
  for (const [w, h, name, big] of [[440, 280, 'promo-pequena-440x280.png', false], [1400, 560, 'promo-marquesina-1400x560.png', true]]) {
    await page.setViewportSize({ width: w, height: h });
    await page.setContent(promo(w, h, big), { waitUntil: 'networkidle' });
    await page.screenshot({ path: path.join(OUT, name) });
  }
  await browser.close();
})();
