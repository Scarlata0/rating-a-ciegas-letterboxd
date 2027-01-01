// "Mapa de películas". Every cell is a film, every region a kind of cinema; inside a region the old ones are on the
// left and the new ones on the right. Moods, genres, decades and parts of the world light up the films that fit.
"use strict";
(() => {
  if (U.Map) return;
  const { h } = U;
  const CW = 2, CH = 3; // A cell, in map units: the shape of a poster.
  const TW = 6, TH = 9; // A cell in the small picture used from afar.
  const clamp = (v, a, b) => Math.max(a, Math.min(b, v));
  const rgb = (n) => [n >> 16 & 255, n >> 8 & 255, n & 255];
  const mix = (a, b, k) => a.map((v, i) => Math.round(v + (b[i] - v) * clamp(k, 0, 1)));
  const css = (c, a = 1) => `rgb(${c[0]} ${c[1]} ${c[2]} / ${a})`;
  const BACK = rgb(0x14181c), WHITE = [255, 255, 255];

  // ---- The films ----

  class Data {
    constructor(buffer) {
      const b = new DataView(buffer), n = this.count = b.getInt32(0), long = b.getInt32(4);
      const lines = new TextDecoder().decode(new Uint8Array(buffer, 8, long)).split("\n"), head = JSON.parse(lines[0]);
      let at = 8 + long;
      const bytes = new Uint8Array(buffer);
      // Numbers are stored as planes: all the first bytes, then all the second ones.
      const column = (size) => {
        const v = new Int32Array(n);
        for (let k = 0; k < size; k++) for (let i = 0; i < n; i++) v[i] = v[i] << 8 | bytes[at++];
        return v;
      };
      this.width = head.w;
      this.height = head.h;
      this.moods = head.moods;
      this.genres = head.genres;
      this.regions = head.regions;
      this.continents = head.conts.map(([name, color, x, y]) => ({ name, color: rgb(parseInt(color, 16)), x, y }));
      this.zones = head.zones.map(([name, continent, x, y, size]) => ({ name, continent, x, y, size, box: null }));
      this.title = [];
      this.original = [];
      this.slug = [];
      for (let i = 1; i <= n; i++) {
        const [t, o = "", slug = ""] = lines[i].split("\t");
        this.title.push(t);
        this.original.push(o);
        this.slug.push(slug || (o || t).toLowerCase().replace(/[^a-z0-9]+/g, "-").replace(/^-|-$/g, "")); // Most are the title itself.
      }
      for (const [name, size] of [["year", 2], ["minutes", 2], ["region", 1], ["genre", 4], ["mood", 2], ["x", 2], ["y", 2], ["zone", 1], ["known", 1]]) this[name] = column(size);
      this.at = new Int32Array(this.width * this.height).fill(-1);
      this.bySlug = new Map();
      this.tint = [];
      for (let i = 0; i < n; i++) {
        const x = this.x[i], y = this.y[i], k = this.zone[i], z = this.zones[k];
        this.at[y * this.width + x] = i;
        this.bySlug.set(this.slug[i], i);
        z.box ??= { l: x, t: y, r: x + 1, b: y + 1 };
        z.box = { l: Math.min(z.box.l, x), t: Math.min(z.box.t, y), r: Math.max(z.box.r, x + 1), b: Math.max(z.box.b, y + 1) };
        this.tint.push(mix(BACK, this.continents[z.continent].color, 0.58 + 0.13 * (k % 3) + 0.07 * ((Math.imul(i, 2654435761) >>> 7) % 5 - 2) / 2));
      }
    }

    // Which film of the map this is, or -1.
    find(slug, name, year) {
      const i = this.bySlug.get(slug);
      if (i !== undefined) return i;
      if (!name || !year) return -1;
      if (!this.names) {
        this.names = new Map();
        for (let k = 0; k < this.count; k++) for (const t of [this.original[k], this.title[k]]) { // The best known first: it keeps the name.
          const key = t && U.plain(t) + "|" + this.year[k];
          if (key && !this.names.has(key)) this.names.set(key, k);
        }
      }
      const p = U.plain(name);
      for (const y of [year, year - 1, year + 1]) {
        const k = this.names.get(p + "|" + y);
        if (k !== undefined) return k;
      }
      return -1;
    }

    search(text, most = 40) {
      const q = U.plain(text), starts = [], has = [];
      if (!q) return [];
      this.plain ??= this.title.map((t, i) => ` ${U.plain(t)} \n ${U.plain(this.original[i])} `);
      for (let i = 0; i < this.count && starts.length < most; i++) {
        const p = this.plain[i];
        if (p.startsWith(" " + q) || p.includes("\n " + q)) starts.push(i);
        else if (has.length < most && p.includes(" " + q)) has.push(i);
      }
      return [...starts, ...has].slice(0, most);
    }
  }

  let reading = null;
  U.openAtlas = () => (reading ??= U.ask("atlas").then(async (text) => {
    const packed = Uint8Array.from(atob(text), (c) => c.charCodeAt(0));
    return (U.atlas = new Data(await new Response(new Blob([packed]).stream().pipeThrough(new DecompressionStream("gzip"))).arrayBuffer()));
  }));

  // ---- The page ----

  U.Map = class {
    constructor() {
      this.mood = this.genre = this.decade = this.region = this.picked = -1;
      this.unseenOnly = true;
      this.haveSeen = false;
      this.seen = new Set();
      this.hidden = new Set(); // What Letterboxd marks as adult.
      this.near = null; // Film whose similar ones are lit, with them.
      this.stops = [];
      this.stop = -1;
      this.turn = 0;
      this.moods = h("div", { class: "chips" });
      this.filters = h("div", { class: "chips" });
      this.canvas = h("canvas", { tabindex: "0", role: "application", "aria-label": "Mapa de películas. Usa la rueda para acercarte y pulsa una región o una película. Con el teclado: flechas, más y menos." });
      this.panel = h("aside", { class: "map-panel", "aria-live": "polite" });
      this.view = h("div", { class: "map" },
        h("div", { class: "map-top" }, h("div", { class: "map-rows" }, this.moods, this.filters),
          h("div", { class: "chips" }, U.chip("Al azar", null, () => this.surprise()), U.chip("Buscar", null, () => this.openSearch()), U.chip("Ver todo", null, () => this.clear(true)))),
        h("div", { class: "map-body" }, h("div", { class: "map-canvas" }, this.canvas,
          h("div", { class: "zoom" }, h("button", { type: "button", "aria-label": "Acercar", onclick: () => this.zoom(1.8) }, "+"), h("button", { type: "button", "aria-label": "Alejar", onclick: () => this.zoom(1 / 1.8) }, "−"))), this.panel));
      this.g = this.canvas.getContext("2d");
      this.covers = new window.Map(); // Posters drawn on the map, the last used at the end.
      this.coming = new Set();
      this.scale = 0;
      this.say("Dibujando el mapa…", "");
      this.touch();
      new ResizeObserver(() => this.resize()).observe(this.canvas.parentElement);
      addEventListener("lbxu-seen", () => this.readSeen());
      U.openAtlas().then((d) => {
        this.data = d;
        this.small = new OffscreenCanvas(d.width * TW, d.height * TH);
        this.relight();
        this.chips();
        this.resize();
        this.offer();
        this.readSeen();
      }).catch((e) => {
        console.error("Mapa:", e);
        this.say("No se ha podido abrir el mapa.", "Recarga la página y prueba otra vez.");
      });
    }

    shown() { this.resize(); }

    async readSeen() {
      let all;
      try {
        all = await U.seen();
      } catch {
        return; // The map works without it.
      }
      if (!U.me()) return;
      this.seen = new Set();
      for (const f of all.values()) {
        const i = this.data.find(f.slug, f.name, f.year);
        if (i >= 0) this.seen.add(i);
      }
      this.haveSeen = true;
      this.relight();
      this.chips();
      if (this.picked < 0) this.offer();
      else this.card();
    }

    // ---- What's lit ----

    chips() {
      const d = this.data;
      this.moods.replaceChildren(...d.moods.map((m, k) => U.chip(m, this.mood === k, () => {
        this.mood = this.mood === k ? -1 : k;
        this.chosen();
      })));
      const eras = Array.from({ length: 11 }, (_, i) => {
        const y = 2020 - 10 * i;
        return y === 1920 ? "Antes de 1930" : y < 2000 ? `Años ${y % 100}` : `Años ${y}`;
      });
      const select = (name, options, now, then) => {
        const s = h("select", { class: "chip" + (now >= 0 ? " on" : ""), "aria-label": name, onchange: () => {
          then(Number(s.value));
          this.chosen();
        } }, h("option", { value: "-1" }, now >= 0 ? "Cualquiera" : name), options.map((o, i) => h("option", { value: String(i), selected: i === now }, o)));
        return s;
      };
      this.filters.replaceChildren(
        select("Género", d.genres, this.genre, (k) => { this.genre = k; }),
        select("Época", eras, this.decade < 0 ? -1 : (2020 - this.decade) / 10, (k) => { this.decade = k < 0 ? -1 : 2020 - 10 * k; }),
        select("Zona del mundo", d.regions, this.region, (k) => { this.region = k; }),
        ...(this.haveSeen ? [U.chip((this.unseenOnly ? "✓ " : "") + "Sin ver", this.unseenOnly, () => {
          this.unseenOnly = !this.unseenOnly;
          this.relight();
          this.chips();
          this.offer();
        })] : []));
    }

    filtered() { return !!this.near || this.mood >= 0 || this.genre >= 0 || this.decade >= 0 || this.region >= 0; }

    fits(i) {
      const d = this.data;
      return (this.mood < 0 || d.mood[i] >> this.mood & 1) && (this.genre < 0 || d.genre[i] >> this.genre & 1) && (this.region < 0 || d.region[i] === this.region)
        && (this.decade < 0 || (this.decade === 1920 ? d.year[i] < 1930 : Math.floor(d.year[i] / 10) * 10 === this.decade));
    }

    relight() {
      const d = this.data;
      this.lit = new Set();
      if (this.near) {
        for (const f of this.near.films) if (f.place >= 0) this.lit.add(f.place);
      } else for (let i = 0; i < d.count; i++) if (this.fits(i) && !(this.unseenOnly && this.filtered() && this.seen.has(i))) this.lit.add(i);
      for (const i of this.hidden) this.lit.delete(i);
      this.repaint();
    }

    // A mood or a filter has changed: goes to the region with most of it.
    chosen() {
      const d = this.data;
      this.near = null;
      this.picked = -1;
      this.relight();
      this.chips();
      const n = d.zones.map(() => 0); // Films that fit, the well-known ones counting more.
      for (const i of this.lit) n[d.zone[i]] += 1.2 - i / d.count;
      const worth = n.map((v, k) => v * Math.sqrt(v / d.zones[k].size));
      this.stops = n.map((_, k) => k).filter((k) => n[k] > 0).sort((a, b) => worth[b] - worth[a]);
      this.stop = -1;
      if (!this.filtered() || !this.lit.size) this.whole();
      else this.nextStop();
      this.offer();
    }

    nextStop() {
      if (!this.stops.length) return;
      this.stop = (this.stop + 1) % this.stops.length;
      this.goZone(this.stops[this.stop]);
    }

    clear(whole) {
      if (!this.data) return;
      this.mood = this.genre = this.decade = this.region = this.picked = -1;
      this.near = null;
      this.stops = [];
      this.relight();
      this.chips();
      if (whole) this.whole();
      this.offer();
    }

    surprise() {
      if (!this.data) return;
      const some = this.best([...this.lit].filter((i) => !this.seen.has(i)), 60);
      if (some.length) this.pick(some[Math.floor(Math.random() * some.length)], true);
    }

    // The most promising ones, with some luck so that it isn't always the same.
    best(some, n) {
      const d = this.data;
      return some.map((i) => [i, d.known[i] / 40 + 0.8 * (1 - i / d.count) + Math.random() * 1.4]).sort((a, b) => b[1] - a[1]).slice(0, n).map(([i]) => i);
    }

    // ---- The panel ----

    say(title, detail, ...more) { this.panel.replaceChildren(h("h3", {}, title), h("p", {}, detail), ...more.filter(Boolean)); }

    // Films to try among what's lit and in sight.
    offer() {
      const d = this.data;
      if (!d || this.picked >= 0) return;
      if (this.near) {
        const { of, films } = this.near;
        this.panel.replaceChildren(h("h3", {}, "Parecidas a " + of), h("p", {}, films.length === 1 ? "1 película" : `${films.length} películas`),
          h("div", { class: "strip" }, films.map(({ film, place }) => (place >= 0 ? this.poster(place) : U.poster(film)))));
        return;
      }
      if (!this.filtered() && this.far()) {
        this.say("¿Qué te apetece?", "Elige un mood arriba, o pulsa una región para entrar. Cada cuadrito es una película: en cada región, las antiguas están a la izquierda y las nuevas a la derecha.");
        return;
      }
      if (!this.lit.size) {
        this.say("No hay ninguna así en el mapa", "Prueba a quitar algún filtro.");
        return;
      }
      const some = this.inSight([...this.lit]).filter((i) => !this.unseenOnly || !this.seen.has(i));
      if (!some.length) {
        this.say("Por aquí no hay ninguna", "Mueve el mapa hacia las zonas iluminadas.", this.stops.length > 0 && U.button("Llévame a una zona ›", () => this.nextStop()));
        return;
      }
      const z = this.middle(), place = this.far() || z < 0 ? "En todo el mapa" : d.zones[z].name;
      this.panel.replaceChildren(h("h3", {}, this.mood >= 0 ? `${d.moods[this.mood]} · ${place}` : place), h("p", {}, some.length === 1 ? "1 película" : `${some.length} películas`),
        this.stops.length > 1 && this.filtered() ? U.button("Otra zona ›", () => this.nextStop()) : "",
        h("div", { class: "strip" }, this.best(some, 18).map((i) => this.poster(i))));
    }

    poster(i, action = () => this.pick(i, true)) {
      const d = this.data, img = h("img", { alt: "", decoding: "async" });
      return U.whenSeen(h("button", { type: "button", class: "poster", title: d.title[i], onclick: action }, h("span", {}, d.title[i]), img), async () => {
        if (await U.load(img, await U.posterOf(this.film(i)))) img.classList.add("here");
      });
    }

    film(i) { return U.film(this.data.slug[i], this.data.original[i] || this.data.title[i], this.data.year[i]); }

    // Chooses a film and shows its card; -1 for none.
    pick(i, fly) {
      this.picked = i;
      if (i < 0) this.offer();
      else {
        if (fly) this.goFilm(i);
        this.card();
      }
      this.draw();
    }

    card() {
      const d = this.data, i = this.picked, now = ++this.turn;
      const people = h("p", {}), state = h("p", { class: "note", role: "status" }, "Buscando en Letterboxd…"), buttons = h("div", { class: "row" });
      const moods = d.moods.filter((_, k) => d.mood[i] >> k & 1).join(", ");
      const picture = this.poster(i, () => {});
      this.panel.replaceChildren(h("div", { class: "card-top" }, picture, h("button", { type: "button", class: "x", "aria-label": "Cerrar", onclick: () => this.pick(-1) }, "×")),
        h("h3", {}, d.title[i]), d.original[i] && d.original[i] !== d.title[i] ? h("p", {}, d.original[i]) : "",
        h("p", { class: "soft" }, d.year[i] + (d.minutes[i] ? " · " + U.time(d.minutes[i]) : "")), people,
        h("p", {}, `${d.zones[d.zone[i]].name} · ${d.regions[d.region[i]]}`), h("p", {}, moods), this.seen.has(i) ? h("p", { class: "green" }, "Ya la has visto") : "", state, buttons);
      U.full(d.slug[i], true).then((f) => {
        if (now !== this.turn || this.picked !== i) return;
        state.remove();
        people.textContent = U.by(f);
        const img = picture.querySelector("img");
        U.posterOf(f).then((urls) => U.load(img, urls)).then((ok) => ok && img.classList.add("here"));
        buttons.append(h("a", { class: "button main", href: U.url(f), target: "_blank", onclick: () => U.opened(f) }, "Ver la ficha"), U.button("Parecidas", () => this.similar(i, f)));
      }, (e) => {
        if (now !== this.turn) return;
        state.textContent = e.code === "404" ? "No está en Letterboxd." : U.trouble(e);
      });
    }

    async similar(i, f) {
      const now = ++this.turn, back = U.button("‹ Volver a la película", () => this.card());
      this.say("Buscando parecidas…", "");
      let got = null;
      try {
        got = (await U.similar(f.slug)).slice(0, 60);
      } catch {
        // Said below.
      }
      if (now !== this.turn || this.picked !== i) return;
      if (!got?.length) {
        this.say(got ? "Letterboxd no tiene parecidas a esta" : "No se han podido buscar. Mira la conexión.", "", back);
        return;
      }
      this.mood = this.genre = this.decade = this.region = this.picked = -1;
      this.stops = [];
      this.near = { of: this.data.title[i], films: got.map((film) => ({ film, place: this.data.find(film.slug, film.name, film.year) })) };
      this.relight();
      this.chips();
      if (this.lit.size) this.fit([...this.lit]);
      this.offer();
    }

    openSearch() {
      if (!this.data) return;
      const d = this.data, list = h("div", { class: "results" });
      const box = h("input", { type: "search", placeholder: "Título de la película", "aria-label": "Título de la película", autocomplete: "off", oninput: () => {
        const found = d.search(box.value).filter((i) => !this.hidden.has(i));
        list.replaceChildren(...found.map((i) => h("button", { type: "button", class: "result", onclick: () => {
          dialog.close();
          if (this.filtered() && !this.lit.has(i)) this.clear();
          this.pick(i, true);
        } }, h("b", {}, d.title[i]), h("small", {}, [d.year[i], d.original[i], d.zones[d.zone[i]].name].filter(Boolean).join(" · ")))));
        if (!found.length && box.value.trim().length > 2) list.append(U.note(`No está en el mapa. Tiene unas ${Math.floor(d.count / 1000)}.000 películas, no todas las de Letterboxd.`));
      } });
      const dialog = U.dialog("Buscar en el mapa", box, list);
      box.focus();
    }

    // ---- Moving ----

    resize() {
      const r = this.canvas.parentElement.getBoundingClientRect(), k = devicePixelRatio || 1;
      if (!r.width || !r.height) return;
      this.w = r.width;
      this.hh = r.height;
      this.canvas.width = Math.round(r.width * k);
      this.canvas.height = Math.round(r.height * k);
      if (!this.data) return;
      const first = !this.scale, whole = !first && this.far();
      this.least = Math.min(this.w / (this.data.width * CW), this.hh / (this.data.height * CH));
      this.most = 150 / CW;
      if (first || whole) this.move(this.data.width * CW / 2, this.data.height * CH / 2, this.least);
      else this.move(this.cx, this.cy, clamp(this.scale, this.least, this.most));
      this.settle();
    }

    mapX(px) { return this.cx + (px - this.w / 2) / this.scale; }
    mapY(py) { return this.cy + (py - this.hh / 2) / this.scale; }
    cell() { return CW * this.scale; }
    far() { return this.scale <= this.least * 1.35; }
    // Cells big enough for a poster, and not so many that they'd never finish loading.
    posters() { return this.cell() >= 43 && this.w / this.cell() * this.hh / (CH * this.scale) < 420; }

    move(x, y, s) {
      const w = this.data.width * CW, t = this.data.height * CH, hw = this.w / 2 / s, hh = this.hh / 2 / s;
      this.scale = s;
      // The edge of the map can reach the middle third of the screen, no further.
      this.cx = hw * 2 >= w ? w / 2 : clamp(x, hw * 0.6, w - hw * 0.6);
      this.cy = hh * 2 >= t ? t / 2 : clamp(y, hh * 0.6, t - hh * 0.6);
      this.draw();
    }

    stopMoving() {
      cancelAnimationFrame(this.flight);
      this.flight = 0;
    }

    // Goes there, drawing back on the way if it's far.
    fly(tx, ty, ts) {
      this.stopMoving();
      if (!this.w || !this.scale) return;
      if (matchMedia("(prefers-reduced-motion: reduce)").matches) {
        this.move(tx, ty, ts);
        this.settle();
        return;
      }
      const fx = this.cx, fy = this.cy, fs = this.scale, screens = Math.hypot(tx - fx, ty - fy) * Math.min(fs, ts) / this.w;
      const dip = Math.max(0, Math.min(Math.log(Math.min(fs, ts) / this.least), Math.log(screens / 1.5 || 1e-9)));
      const long = Math.min(1100, 380 + 220 * screens), from = performance.now();
      const step = (now) => {
        const p = clamp((now - from) / long, 0, 1), k = (1 - Math.cos(Math.PI * p)) / 2;
        this.move(fx + (tx - fx) * k, fy + (ty - fy) * k, clamp(Math.exp(Math.log(fs) + (Math.log(ts) - Math.log(fs)) * k - dip * 4 * k * (1 - k)), this.least, this.most));
        this.flight = p < 1 ? requestAnimationFrame(step) : 0;
        if (p === 1) this.settle();
      };
      this.flight = requestAnimationFrame(step);
    }

    whole() { this.fly(this.data.width * CW / 2, this.data.height * CH / 2, this.least); }
    zoom(by) { if (this.data) this.fly(this.cx, this.cy, clamp(this.scale * by, this.least, this.most)); }
    goFilm(i) { this.fly((this.data.x[i] + 0.5) * CW, (this.data.y[i] + 0.5) * CH, Math.max(this.scale, 76 / CW)); }

    fit(films) {
      const xs = films.map((i) => this.data.x[i]), ys = films.map((i) => this.data.y[i]);
      const l = Math.min(...xs), r = Math.max(...xs) + 1, t = Math.min(...ys), b = Math.max(...ys) + 1;
      this.fly((l + r) / 2 * CW, (t + b) / 2 * CH, clamp(Math.min(this.w / ((r - l + 8) * CW), this.hh / ((b - t + 8) * CH)), this.least, this.most));
    }

    // Shows a region with its posters; if it's too big for that, the part with most lit films.
    goZone(k) {
      const d = this.data, { l, t, r, b } = d.zones[k].box, want = 44 / CW;
      const s = clamp(Math.min(this.w / ((r - l + 1) * CW), this.hh / ((b - t + 1) * CH)), this.least, 72 / CW);
      let bx = (l + r) / 2, by = (t + b) / 2;
      if (s >= want) {
        this.fly(bx * CW, by * CH, s);
        return;
      }
      const hw = this.w / 2 / want / CW, hh = this.hh / 2 / want / CH, mine = [...this.lit].filter((i) => d.zone[i] === k), mx = bx, my = by;
      let most = -1;
      for (let y = Math.min(t + hh, my); y <= Math.max(b - hh, my); y++) for (let x = Math.min(l + hw, mx); x <= Math.max(r - hw, mx); x++) {
        let n = 0;
        for (const i of mine) if (Math.abs(d.x[i] + 0.5 - x) < hw && Math.abs(d.y[i] + 0.5 - y) < hh) n++;
        if (n > most) [most, bx, by] = [n, x, y];
      }
      this.fly(bx * CW, by * CH, want);
    }

    touch() {
      const c = this.canvas, down = new window.Map();
      let moved = 0, speed = [0, 0], lastAt = 0, gap = 0;
      const at = (e) => {
        const r = c.getBoundingClientRect();
        return [e.clientX - r.left, e.clientY - r.top];
      };
      const about = (px, py, s) => { // Changes the scale with that point where it is.
        const mx = this.mapX(px), my = this.mapY(py);
        this.move(mx - (px - this.w / 2) / s, my - (py - this.hh / 2) / s, s);
      };
      c.addEventListener("pointerdown", (e) => {
        if (!this.data || e.button) return;
        this.stopMoving();
        c.setPointerCapture(e.pointerId);
        down.set(e.pointerId, at(e));
        if (down.size === 1) moved = 0;
        speed = [0, 0];
        gap = 0;
      });
      c.addEventListener("pointermove", (e) => {
        const p = at(e), old = down.get(e.pointerId);
        if (!this.data) return;
        if (!old) {
          const i = this.under(...p);
          c.style.cursor = i >= 0 ? "pointer" : "grab";
          c.title = i >= 0 && this.cell() >= 12 ? `${this.data.title[i]} (${this.data.year[i]})` : "";
          return;
        }
        down.set(e.pointerId, p);
        const dx = p[0] - old[0], dy = p[1] - old[1];
        moved += Math.hypot(dx, dy);
        if (down.size === 1) {
          if (moved < 4) return;
          c.style.cursor = "grabbing";
          this.move(this.cx - dx / this.scale, this.cy - dy / this.scale, this.scale);
          const ms = Math.max(1, e.timeStamp - lastAt);
          lastAt = e.timeStamp;
          speed = [speed[0] * 0.6 + dx / ms * 0.4, speed[1] * 0.6 + dy / ms * 0.4];
        } else {
          const [a, b] = [...down.values()], now = Math.hypot(a[0] - b[0], a[1] - b[1]);
          if (gap) about((a[0] + b[0]) / 2, (a[1] + b[1]) / 2, clamp(this.scale * now / gap, this.least, this.most));
          gap = now;
        }
      });
      const up = (e) => {
        if (!down.delete(e.pointerId)) return;
        gap = 0;
        if (e.type === "pointercancel" || down.size) return;
        c.style.cursor = "grab";
        if (moved < 4) {
          this.tap(...at(e));
          return;
        }
        if (e.timeStamp - lastAt > 60) speed = [0, 0];
        const slide = () => { // It keeps going a little.
          speed = speed.map((v) => v * 0.93);
          if (Math.hypot(...speed) < 0.03) {
            this.flight = 0;
            this.settle();
            return;
          }
          this.move(this.cx - speed[0] * 16 / this.scale, this.cy - speed[1] * 16 / this.scale, this.scale);
          this.flight = requestAnimationFrame(slide);
        };
        slide();
      };
      c.addEventListener("pointerup", up);
      c.addEventListener("pointercancel", up);
      c.addEventListener("wheel", (e) => {
        e.preventDefault();
        if (!this.data) return;
        this.stopMoving();
        const by = e.deltaMode === 1 ? e.deltaY * 30 : e.deltaY;
        about(...at(e), clamp(this.scale * Math.exp(-clamp(by, -240, 240) * 0.0022), this.least, this.most));
        this.settle();
      }, { passive: false });
      c.addEventListener("keydown", (e) => {
        if (!this.data) return;
        const step = 90 / this.scale, go = { ArrowLeft: [-step, 0], ArrowRight: [step, 0], ArrowUp: [0, -step], ArrowDown: [0, step] }[e.key];
        if (go) this.move(this.cx + go[0], this.cy + go[1], this.scale);
        else if (e.key === "+" || e.key === "=") this.zoom(1.5);
        else if (e.key === "-") this.zoom(1 / 1.5);
        else if (e.key === "Enter") this.tap(this.w / 2, this.hh / 2);
        else return;
        e.preventDefault();
        this.settle();
      });
    }

    tap(px, py) {
      const i = this.under(px, py);
      if (i < 0) {
        if (this.picked >= 0) this.pick(-1);
        else if (this.near) this.clear();
      } else if (this.cell() < 18) {
        this.picked = -1;
        this.goZone(this.data.zone[i]);
      } else this.pick(i, false);
    }

    under(px, py) {
      const d = this.data, x = Math.floor(this.mapX(px) / CW), y = Math.floor(this.mapY(py) / CH);
      const i = x < 0 || y < 0 || x >= d.width || y >= d.height ? -1 : d.at[y * d.width + x];
      return this.hidden.has(i) ? -1 : i;
    }

    // `edge`: how much of a cell may be out of the screen.
    inSight(films, edge = 0.4) {
      const d = this.data, l = this.mapX(0) / CW, r = this.mapX(this.w) / CW, t = this.mapY(0) / CH, b = this.mapY(this.hh) / CH;
      return films.filter((i) => d.x[i] + 1 - edge > l && d.x[i] + edge < r && d.y[i] + 1 - edge > t && d.y[i] + edge < b);
    }

    // The region in the middle of the screen, or the one with most films in sight.
    middle() {
      const i = this.under(this.w / 2, this.hh / 2), n = new window.Map();
      if (i >= 0) return this.data.zone[i];
      let best = -1;
      for (const f of this.cells()) {
        const z = this.data.zone[f];
        n.set(z, (n.get(z) || 0) + 1);
        if (best < 0 || n.get(z) > n.get(best)) best = z;
      }
      return best;
    }

    // Films whose cell touches the screen.
    *cells() {
      const d = this.data;
      const x0 = Math.max(0, Math.floor(this.mapX(0) / CW)), x1 = Math.min(d.width - 1, Math.floor(this.mapX(this.w) / CW));
      const y0 = Math.max(0, Math.floor(this.mapY(0) / CH)), y1 = Math.min(d.height - 1, Math.floor(this.mapY(this.hh) / CH));
      for (let y = y0; y <= y1; y++) for (let x = x0; x <= x1; x++) {
        const i = d.at[y * d.width + x];
        if (i >= 0 && !this.hidden.has(i)) yield i;
      }
    }

    // Call when it may have stopped: a moment later it looks for the posters in sight.
    settle() {
      clearTimeout(this.timer);
      this.timer = setTimeout(async () => {
        if (!this.data || !this.scale || !this.view.isConnected) return;
        if (this.flight) {
          this.settle();
          return;
        }
        const was = this.last;
        if (!was || Math.hypot(this.cx - was[0], this.cy - was[1]) * this.scale > this.w * 0.3 || Math.abs(Math.log(this.scale / was[2])) > 0.25) {
          this.last = [this.cx, this.cy, this.scale];
          if (this.picked < 0 && !this.near) this.offer();
        }
        this.draw();
        if (!this.posters()) return;
        const some = [...this.cells()].sort((a, b) => this.lit.has(b) - this.lit.has(a));
        for (const i of some) {
          const slug = this.data.slug[i], had = U.covers.has(slug);
          U.cover(slug, () => this.view.isConnected && this.posters() && this.inSight([i], 0).length > 0).then((p) => {
            if (p?.adult && !this.hidden.has(i)) {
              this.hidden.add(i);
              if (this.picked === i) this.pick(-1);
              this.relight();
            } else if (!had) this.draw();
          });
        }
      }, 220);
    }

    // ---- Drawing ----

    // The poster of a film if it's here; if not, it's on its way.
    cover(i) {
      const slug = this.data.slug[i], got = this.covers.get(slug);
      if (got) {
        this.covers.delete(slug);
        this.covers.set(slug, got);
        return got;
      }
      const p = U.covers.get(slug);
      if (!p?.url || this.coming.has(slug) || this.coming.size > 24 || this.flight) return null;
      this.coming.add(slug);
      const img = new Image();
      U.posterOf(this.film(i)).then((urls) => U.load(img, [...urls, p.url])).then((ok) => {
        if (ok) {
          this.covers.set(slug, img);
          if (this.covers.size > 1200) this.covers.delete(this.covers.keys().next().value);
          this.coming.delete(slug);
        } else setTimeout(() => this.coming.delete(slug), 20000);
        this.draw();
      });
      return null;
    }

    shade(i) {
      const c = this.data.tint[i];
      return !this.lit.has(i) ? mix(BACK, c, 0.2) : this.seen.has(i) ? mix(BACK, c, 0.5) : this.filtered() ? mix(c, WHITE, 0.12) : c;
    }

    repaint() {
      const d = this.data, g = this.small.getContext("2d");
      g.fillStyle = css(BACK);
      g.fillRect(0, 0, this.small.width, this.small.height);
      for (let i = 0; i < d.count; i++) {
        if (this.hidden.has(i)) continue;
        g.fillStyle = css(this.shade(i));
        g.fillRect(d.x[i] * TW, d.y[i] * TH, TW - 1, TH - 1);
      }
      this.draw();
    }

    draw() {
      if (this.drawing) return;
      this.drawing = requestAnimationFrame(() => {
        this.drawing = 0;
        if (this.data && this.scale && this.w) this.paint();
      });
    }

    paint() {
      const d = this.data, g = this.g, k = this.canvas.width / this.w, w = CW * this.scale, t = CH * this.scale;
      const left = this.w / 2 - this.cx * this.scale, top = this.hh / 2 - this.cy * this.scale;
      g.setTransform(k, 0, 0, k, 0, 0);
      g.fillStyle = css(BACK);
      g.fillRect(0, 0, this.w, this.hh);
      if (this.cell() < 12) g.drawImage(this.small, left, top, d.width * w, d.height * t);
      else {
        const pictures = this.posters(), gap = Math.min(2, w * 0.04);
        for (const i of this.cells()) this.paintCell(i, left + d.x[i] * w + gap, top + d.y[i] * t + gap, w - 2 * gap, t - 2 * gap, pictures);
      }
      if (this.picked >= 0) {
        g.strokeStyle = "#00e054";
        g.lineWidth = 3;
        g.beginPath();
        g.roundRect(left + d.x[this.picked] * w, top + d.y[this.picked] * t, Math.max(w, 6), Math.max(t, 9), 3);
        g.stroke();
      }
      this.names(left, top, w, t);
    }

    paintCell(i, x, y, w, t, pictures) {
      const g = this.g, on = this.lit.has(i), seen = this.seen.has(i);
      g.fillStyle = css(this.shade(i));
      g.fillRect(x, y, w, t);
      if (!pictures) return;
      const img = this.cover(i);
      if (img) {
        const r = Math.min(img.naturalWidth / 2, img.naturalHeight / 3), sw = r * 2, sh = r * 3; // The middle of it, as 2:3.
        g.globalAlpha = !on ? 0.2 : seen ? 0.43 : 1;
        g.drawImage(img, (img.naturalWidth - sw) / 2, (img.naturalHeight - sh) / 2, sw, sh, x, y, w, t);
        g.globalAlpha = 1;
      } else if (w >= 36) this.paintTitle(this.data.title[i], x, y, w, t, on);
      if (!on || !seen) return;
      const r = Math.min(9, w * 0.16), cx = x + w - r * 1.4, cy = y + r * 1.4;
      g.fillStyle = "#00e054";
      g.beginPath();
      g.arc(cx, cy, r, 0, 7);
      g.fill();
      g.strokeStyle = css(BACK);
      g.lineWidth = r * 0.3;
      g.beginPath();
      g.moveTo(cx - r * 0.45, cy);
      g.lineTo(cx - r * 0.1, cy + r * 0.38);
      g.lineTo(cx + r * 0.5, cy - r * 0.35);
      g.stroke();
    }

    font(size) { this.g.font = `600 ${size}px Graphik-Semibold-Web, system-ui, sans-serif`; }

    // The title inside its cell, in up to five lines.
    paintTitle(s, x, y, w, t, on) {
      const g = this.g, room = w * 0.88, words = s.split(" ");
      let size = clamp(w * 0.15, 8, 14);
      this.font(size);
      const widest = Math.max(...words.map((v) => g.measureText(v).width));
      if (widest > room) this.font(size = Math.max(size * 0.55, size * room / widest));
      const lines = [];
      for (const v of words) {
        const longer = lines.length ? lines[lines.length - 1] + " " + v : v;
        if (lines.length && g.measureText(longer).width <= room) lines[lines.length - 1] = longer;
        else lines.push(v);
      }
      g.textAlign = "center";
      g.fillStyle = on ? "#fff" : "#ffffff55";
      const n = Math.min(5, lines.length);
      for (let k = 0; k < n; k++) g.fillText(lines[k], x + w / 2, y + t / 2 - (n - 1) * size * 0.58 + size * 0.35 + k * size * 1.16, w);
    }

    names(left, top, w, t) {
      const d = this.data, cell = this.cell(), taken = [];
      if (cell < 7) {
        for (const c of d.continents) this.name(c.name, left + c.x * w, top + c.y * t, cell < 4 ? 13 : 17, true, taken);
      } else if (cell < 28) {
        for (const z of [...d.zones].sort((a, b) => b.size - a.size)) this.name(z.name, left + z.x * w, top + z.y * t, cell < 12 ? 13 : 16, false, taken);
      } else {
        const z = d.zones[this.middle()], g = this.g;
        if (!z) return;
        const c = d.continents[z.continent], s = `${c.name} › ${z.name}`;
        this.font(13);
        g.textAlign = "center";
        const half = g.measureText(s).width / 2 + 14;
        g.fillStyle = css(BACK, 0.9);
        g.beginPath();
        g.roundRect(this.w / 2 - half, 10, half * 2, 30, 15);
        g.fill();
        g.fillStyle = css(mix(c.color, WHITE, 0.45));
        g.fillText(s, this.w / 2, 30);
      }
    }

    // A name on the map, in one or two lines, unless another one is there already.
    name(s, px, py, size, always, taken) {
      if (px < -60 || py < -20 || px > this.w + 60 || py > this.hh + 20) return;
      const g = this.g, lines = [s];
      this.font(size);
      g.textAlign = "center";
      if (s.length > 13) {
        const cuts = [...s.matchAll(/ /g)].map((m) => m.index).sort((a, b) => Math.abs(a - s.length / 2) - Math.abs(b - s.length / 2));
        if (cuts.length) lines.splice(0, 1, s.slice(0, cuts[0]), s.slice(cuts[0] + 1));
      }
      const half = Math.max(...lines.map((l) => g.measureText(l).width)) / 2, high = size * 0.6 * lines.length;
      if (always) px = clamp(px, half + 4, this.w - half - 4);
      // The big names all have to be there, so they move a little if they need to.
      for (const off of always ? [0, 10, -10, 20, -20, 30, -30] : [0]) {
        const y = py + off, box = [px - half, y - high, px + half, y + high];
        if (taken.some((r) => r[0] < box[2] && box[0] < r[2] && r[1] < box[3] && box[1] < r[3])) continue;
        taken.push(box);
        g.shadowColor = "#000";
        g.shadowBlur = 5;
        g.fillStyle = "#fff";
        lines.forEach((l, k) => g.fillText(l, px, y + size * (lines.length === 1 ? 0.35 : k ? 0.95 : -0.2)));
        g.shadowBlur = 0;
        return;
      }
    }
  };
})();
