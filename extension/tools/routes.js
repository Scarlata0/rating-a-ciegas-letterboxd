// "Rutas de directores": choose one and follow a treasure map through some of their features; at the end, what to
// watch next. Never mentions ratings or how popular something is.
"use strict";
(() => {
  if (U.Routes) return;
  const { h } = U;
  const ENTRY = 0, KEY = 1, SIDE = 2, RARE = 3, TREASURE = 4;
  const SIZES = [[5, "Corta"], [9, "Normal"], [14, "Larga"]];
  const MOST = 100, KEPT = 30; // Films whose page is read, and routes remembered.
  const clamp = (v, a, b) => Math.max(a, Math.min(b, v));
  const year = () => new Date().getFullYear();
  const names = (list) => list.slice(0, 2).map((n) => `«${n}»`).join(" y ");
  // Out already, not for TV, and not a short.
  const feature = (f) => f.loaded && !f.tv && f.year && f.year <= year() && (!f.date || f.date.slice(0, 10) <= new Date().toISOString().slice(0, 10)) && (!f.minutes || f.minutes >= 40);

  // ---- Reading ----

  const person = (role, slug, most) => U.list(`/${role}/${slug}/by/popular/`, most).catch((e) => {
    if (e.code !== "404") throw e;
    return U.list(`/${role}/${slug}/`, most);
  });

  const works = new Map();
  // Every feature of a director, the best known first.
  function work(slug, progress) {
    const old = works.get(slug);
    if (old) return old;
    const job = (async () => {
      const list = await person("director", slug, 10), seen = U.seen().catch(() => null);
      const read = list.slice(0, MOST), had = (await U.each(read, (x) => U.full(x.film.slug, true), progress)).length;
      await seen;
      const films = read.map((x) => x.film).filter(feature), doc = list.doc;
      const name = films.flatMap((f) => f.directors).find((d) => d.slug === slug)?.name || doc.querySelector('h1 .prettify, h1[class*="title"] .prettify')?.textContent.trim() || "";
      const photo = doc.querySelector(".person-image img, .avatar.person-image img")?.src || "";
      await U.wikidata(films).catch(() => null); // There's still what Letterboxd says.
      const facts = new U.Facts(slug, films, list.whole && list.length <= MOST && had === read.length);
      return { slug, name, photo: /^https:/.test(photo) && !/empty/.test(photo) ? photo : "", films, facts, all: new Set(list.map((x) => x.film.slug)), told: had * 2 >= read.length };
    })();
    works.set(slug, job);
    job.catch(() => works.delete(slug));
    return job;
  }

  // ---- Which films, and in what order ----

  class Plan {
    constructor({ films, facts }, size) {
      this.facts = facts;
      const alone = films.filter((f) => f.directors.length <= 2); // Without films made by a crowd, unless that's how this one works.
      this.films = alone.length >= size && alone.length * 3 > films.length * 2 ? alone : films;
      this.size = Math.min(size, this.films.length);
      this.stops = [];
      this.taken = new Set();
      this.measure();
    }

    // From 0 to 1: how known and how liked each film is, among this director's.
    measure() {
      const { films } = this, n = films.length, rated = films.filter((f) => f.rating > 0);
      const mean = rated.reduce((s, f) => s + f.rating, 0) / (rated.length || 1);
      const spread = rated.length < 2 ? 1 : Math.max(0.15, Math.sqrt(rated.reduce((s, f) => s + (f.rating - mean) ** 2, 0) / rated.length));
      this.documentarian = films.filter((f) => f.genres.includes("Documentary")).length * 5 > n * 2;
      this.known = new Map(films.map((f, i) => [f, n === 1 ? 1 : 1 - i / (n - 1)]));
      // A few votes can give any rating, so the less known it is, the closer to the average it counts.
      this.good = new Map(films.map((f) => [f, clamp(0.5 + (f.rating > 0 ? (f.rating - mean) / spread * (0.4 + 0.6 * this.known.get(f)) : -0.6) / 4, 0, 1)]));
    }

    // The best film still free with popularity between `low` and `high`, or anywhere if there's none.
    best(low, high, score) {
      const free = this.films.filter((f) => !this.taken.has(f)), some = free.filter((f) => this.known.get(f) >= low && this.known.get(f) <= high);
      return (some.length ? some : free).map((f) => [f, score(f)]).reduce((a, b) => (!a || b[1] > a[1] ? b : a), null)?.[0];
    }

    add(film, stage) {
      if (!film) return;
      this.stops.push({ film, stage, why: "", saga: "" });
      this.taken.add(film);
    }

    // What to take off a film that repeats a saga, or a documentary when that isn't what this director does.
    repeats(f) {
      if (this.size === this.films.length) return 0; // They all get in.
      let less = 0;
      const same = f.saga ? this.stops.filter((s) => s.film.saga === f.saga).length : 0;
      if (same) less += this.size <= 5 || same > 1 ? 2 : 0.15;
      if (!this.documentarian && f.genres.includes("Documentary")) less += 0.3 + 0.5 * this.stops.filter((s) => s.film.genres.includes("Documentary")).length;
      return less;
    }
    newGenres(f) {
      const fresh = f.genres.filter((g) => g !== "TV Movie" && !this.stops.some((s) => s.film.genres.includes(g))).length;
      return f.genres.length ? Math.min(1, fresh / 2 + (fresh === f.genres.length ? 0.5 : 0)) : 0;
    }
    newDecade(f) { return this.stops.some((s) => Math.floor(s.film.year / 10) === Math.floor(f.year / 10)) ? 0 : 1; }
    adds(f) { return this.facts.adds(f, this.stops.map((s) => s.film)); }

    // The first film of its saga by this director, if it isn't this one.
    before(f) {
      const first = f.saga ? this.films.filter((x) => x.saga === f.saga).reduce((a, x) => (x.year < a.year ? x : a), f) : f;
      return first === f ? null : first;
    }

    build() {
      const n = this.films.length, { known, good, size } = this;
      if (!n) return [];
      const weight = (f) => 0.6 * known.get(f) + 0.4 * good.get(f);
      // Where to begin: well known, well liked, not too long, and not halfway through a saga.
      this.add(this.best(1 - clamp(n * 0.15, 2, 8) / Math.max(1, n - 1), 1, (f) => 0.7 * known.get(f) + 0.5 * good.get(f) + 0.1 * this.adds(f)
        - (f.minutes > 165 ? 0.15 : 0) - (this.before(f) ? 0.4 : 0) - this.repeats(f)), ENTRY);
      const treasure = size >= 4 ? 1 : 0, rare = size >= 7 ? Math.round(size * 0.2) : 0, side = size >= 5 ? Math.max(1, Math.round(size * 0.2)) : 0;
      for (let i = size - 1 - treasure - rare - side; i > 0; i--) this.add(this.best(0.3, 1, (f) => weight(f) + 0.4 * this.adds(f) + 0.06 * this.newDecade(f) - this.repeats(f)), KEY);
      // Little seen, but not the very bottom of a long list: there, hardly anyone has rated them.
      const bottom = n >= 12 ? 0.25 : 0, top = 1 - Math.min(0.5, 20 / n), far = 1 - Math.min(0.6, 26 / n);
      const last = treasure ? this.best(bottom, far, (f) => good.get(f) + 0.4 * this.adds(f) + 0.3 * (1 - known.get(f)) - this.repeats(f) - (f.saga ? 0.5 : 0)) : null;
      if (last) this.taken.add(last);
      for (let i = 0; i < side; i++) this.add(this.best(0.35, 1, (f) => 0.5 * weight(f) + 0.5 * this.adds(f) + 0.35 * this.newGenres(f) + 0.3 * this.newDecade(f) - this.repeats(f)), SIDE);
      for (let i = 0; i < rare; i++) this.add(this.best(bottom, top, (f) => good.get(f) + 0.5 * this.adds(f) + 0.12 * this.newGenres(f) + 0.12 * this.newDecade(f) - this.repeats(f)), RARE);
      this.add(last, TREASURE);

      const { stops } = this;
      stops.sort((a, b) => a.stage - b.stage || a.film.year - b.film.year); // Within each part, as they were made.
      // Films of one saga trade places until they come in order.
      for (let i = 0; i < stops.length; i++) for (let j = i + 1; j < stops.length; j++) {
        const a = stops[i].film, b = stops[j].film;
        if (a.saga && a.saga === b.saga && a.year > b.year) [stops[i].film, stops[j].film] = [b, a];
      }
      return this.explain();
    }

    // The same route again from what was saved, or null if a film is gone.
    again(saved) {
      const by = new Map(this.films.map((f) => [f.slug, f]));
      for (const [slug, stage] of saved) this.add(by.get(slug), stage);
      return this.stops.length === saved.length ? this.explain() : null;
    }

    explain() {
      this.facts.explain(this.stops);
      this.stops.forEach((s, i) => {
        const first = this.before(s.film);
        if (first && !this.stops.slice(0, i).some((x) => x.film === first)) s.saga = `Es de una saga que empieza en «${first.name}».`;
      });
      return this.stops;
    }
  }

  // ---- What to watch next ----

  const nexts = new Map();
  async function next(w, stops) {
    if (nexts.has(w.slug)) return nexts.get(w.slug);
    const seeds = stops.slice(0, 9), all = new Map();
    const pick = (film, much, seed) => {
      if (w.all.has(film.slug) || !film.year || film.year > year()) return;
      const p = all.get(film) || { film, score: 0, like: new Map() };
      all.set(film, p);
      p.score += much;
      if (seed) p.like.set(seed, much);
    };
    let wrong = null;
    const safe = (job) => job.catch((e) => {
      wrong = e;
      return [];
    });
    // The heart of the route counts most, and what they've liked best counts more.
    await Promise.all([...seeds.map(async ({ film, stage }) => {
      const weight = (stage <= KEY ? 1 : 0.7) * (film.mine >= 4 ? 1.4 : film.mine > 0 && film.mine <= 2 ? 0.4 : 1);
      (await safe(U.similar(film.slug))).filter((f) => !w.all.has(f.slug)).slice(0, 12).forEach((f, i) => pick(f, weight * 4 / (4 + i), film));
    }), ...w.facts.writers(2).map(async (slug) => {
      (await safe(person("writer", slug, 1))).map((x) => x.film).filter((f) => !w.all.has(f.slug)).slice(0, 12).forEach((f, i) => pick(f, 0.9 * 4 / (4 + i)));
    })]);
    if (!all.size && wrong) throw wrong;
    const sorted = (some) => [...some].sort((a, b) => b.score - a.score);
    let best = sorted(all.values()).slice(0, 45);
    await U.each(best, (p) => U.full(p.film.slug));
    best = best.filter((p) => feature(p.film) && p.film.directors.length && !p.film.directors.some((d) => d.slug === w.slug));

    // Directors first: what they're worth is the sum of their films that came up, the best ones most.
    const people = new Map();
    for (const p of best) if (p.film.directors.length <= 2) for (const d of p.film.directors) {
      const x = people.get(d.slug) || { ...d, through: p, score: 0, times: 0 };
      people.set(d.slug, x);
      x.score += p.score / ++x.times;
    }
    const films = seeds.map((s) => s.film), like = (p) => [...p.like].sort((a, b) => b[1] - a[1]).map(([f]) => f.name);
    const directors = sorted(people.values()).slice(0, 4).map((d) => {
      const first = like(d.through)[0], same = first ? "" : w.facts.shared(d.through.film);
      return { slug: d.slug, name: d.name, note: `Por «${d.through.film.name}»${first ? `, parecida a «${first}»` : same && ", " + same}` };
    });
    const fresh = best.filter((p) => !p.film.watched), had = new Set(), some = [];
    for (const p of fresh) if (w.facts.shared(p.film)) p.score *= 1.35;
    for (const p of sorted(fresh)) {
      const close = like(p), same = w.facts.shared(p.film, close.length ? null : films), by = U.by(p.film);
      const why = [same && same.charAt(0).toUpperCase() + same.slice(1) + ".", close.length && `Parecida a ${names(close)}.`].filter(Boolean).join(" ");
      if (!why || had.has(by) || some.length === 6) continue; // One film for each director.
      had.add(by);
      some.push({ film: p.film, why });
    }
    const found = { films: some, directors };
    nexts.set(w.slug, found);
    return found;
  }

  // ---- Who to suggest ----

  const START = [["alfred-hitchcock", "Alfred Hitchcock"], ["agnes-varda", "Agnès Varda"], ["akira-kurosawa", "Akira Kurosawa"], ["pedro-almodovar", "Pedro Almodóvar"],
    ["martin-scorsese", "Martin Scorsese"], ["hayao-miyazaki", "Hayao Miyazaki"], ["wong-kar-wai", "Wong Kar-wai"], ["jane-campion", "Jane Campion"],
    ["david-lynch", "David Lynch"], ["billy-wilder", "Billy Wilder"]];

  // `show` is called as soon as there's something, and again with the rest.
  async function suggest(show, progress) {
    const key = "taste:" + U.me()?.user, kept = U.me() && await U.store.get(key);
    if (kept && Date.now() - kept.at < U.DAY) {
      show(kept, true);
      return;
    }
    const loved = U.me() ? (await U.loved()).slice(0, 50) : [];
    if (!loved.length) {
      show({ liked: [], fresh: START.map(([slug, name]) => ({ slug, name, note: "" })), popular: true }, true);
      return;
    }
    await U.each(loved, (f) => U.full(f.slug), progress);
    const count = (map, f, score, because) => {
      if (f.directors.length <= 3) for (const d of f.directors) {
        const x = map.get(d.slug) || { slug: d.slug, name: d.name, score: 0, because: [] };
        map.set(d.slug, x);
        x.score += score;
        x.because.push(because);
      }
    };
    const best = (map, note) => [...map.values()].sort((a, b) => b.score - a.score).slice(0, 12).map((d) => ({ slug: d.slug, name: d.name, note: note(d.because) }));
    const known = new Map(), fresh = new Map(), asked = new Set();
    loved.forEach((f, i) => count(known, f, 2 - 1.5 * i / loved.length, f.name));
    const all = { at: Date.now(), liked: best(known, (b) => "Por " + names(b)), fresh: [] };
    show(all, false);
    const seeds = loved.filter((f) => f.directors.length && !asked.has(U.by(f)) && asked.add(U.by(f))).slice(0, 5); // One film for each of their directors.
    await U.each(seeds, async (f) => {
      const near = (await U.similar(f.slug)).slice(0, 10);
      await U.each(near, (x) => U.full(x.slug));
      near.forEach((x, i) => count(fresh, x, 1 / (3 + i), f.name));
    });
    for (const d of known.keys()) fresh.delete(d);
    all.fresh = best(fresh, (b) => `Porque te gustó «${b[0]}»`);
    U.store.set(key, all);
    show(all, true);
  }

  // ---- The map ----

  const PARTS = [["Punto de partida", "Para entrar en su cine sin haber visto nada suyo."],
    ["Las imprescindibles", "Lo que mejor resume su cine y a la gente con la que lo hace."],
    ["Otros territorios", "Donde prueba otra cosa: otro género, otra época, otras manos."],
    ["Rincones ocultos", "Más allá de las de siempre: cada una cuenta algo que las anteriores no."],
    ["El tesoro", "Para el final: se disfruta más con el resto del camino hecho."]];
  const DOODLES = [
    "M-30 18L-12-14L2 10M-6-4L8-22L32 18M-12-14L-9 2M8-22L13-2M15-8L20 8", // Mountains.
    [0, 1, 2].map((i) => `M${i === 1 ? -20 : -30} ${i * 12 - 10}` + "q5-9 10 0q3 4 6 0".repeat(3)).join(""), // Sea.
    "M-28 20Q0 6 28 20M0 13Q-4-4 4-16M4-16Q-10-26-20-12M4-16Q16-28 24-12M4-16Q-6-12-10-2M4-16Q14-12 15-2", // A palm on its island.
    "M-26 8L26 8Q20 22 12 22L-14 22Q-22 20-26 8M0 8L0-28M0-24Q22-14 18 2L0 2M0-20Q-16-12-16 2L0 2", // A ship.
    [0, 1, 2].map((i) => `M${i * 20 - 20} ${i === 1 ? 6 : 16}v-8m-9 0h18l-9-22z`).join(""), // Woods.
    "M-32 14Q-30-8-20-8Q-12-8-10 14M-2 14Q2-12 10-4Q14 2 15 14M23 14Q20-16 30-20Q38-20 36-12L29-11M-36 18L36 18"]; // A sea serpent.
  const CROSS = '<path d="M-19-19L19 19M19-19L-19 19" stroke="#ff8000" stroke-width="9" stroke-linecap="round"/>';
  const CHEST = '<rect x="-32" y="-28" width="64" height="28" rx="14" fill="#ff8000"/><rect x="-32" y="-8" width="64" height="36" rx="4" fill="#ff8000"/>'
    + '<path d="M-32-6h64v4h-64z" fill="#14181c"/><path d="M-22-2h6v30h-6zM16-2h6v30h-6z" fill="#40bcf4"/><circle cy="2" r="8" fill="#00e054"/><circle cy="2" r="2.5" fill="#14181c"/>';

  const svg = (tag, props) => {
    const n = document.createElementNS("http://www.w3.org/2000/svg", tag);
    for (const [k, v] of Object.entries(props || {})) n.setAttribute(k, v);
    return n;
  };

  // A dashed trail from film to film, down to the X.
  class Trail {
    constructor() {
      this.ink = svg("svg", { class: "ink", "aria-hidden": "true" });
      this.view = h("div", { class: "trail" });
      new ResizeObserver(() => this.trace()).observe(this.view);
    }

    show(stops) {
      const start = h("i", { class: "start" });
      this.view.replaceChildren(this.ink, start);
      this.anchors = [start];
      this.walked = [true];
      this.next = null;
      let stage = -1;
      stops.forEach((s, i) => {
        if (s.stage !== stage) {
          stage = s.stage;
          this.view.append(h("h3", { class: "part" + (stage === TREASURE ? " gold" : "") }, PARTS[stage][0]), h("p", { class: "purpose" }, PARTS[stage][1]));
        }
        const f = s.film, here = !this.next && !f.watched, poster = U.poster(f);
        const row = h("article", { class: ["stop", i % 2 && "right", here && "here", f.watched && "seen", stage === TREASURE && "gold"].filter(Boolean).join(" ") },
          h("div", { class: "picture" }, poster, h("span", { class: "number", "aria-label": f.watched ? "Vista" : `Parada ${i + 1}` }, f.watched ? "✓" : String(i + 1))),
          h("div", { class: "words" }, here && h("p", { class: "green strong" }, "Tu siguiente parada"), h("b", {}, f.name), h("p", { class: "soft" }, U.facts(f)),
            s.why && h("p", { class: "why" }, s.why), s.saga && h("p", { class: "orange" }, s.saga), f.watched && h("p", { class: "green" }, "Ya la has visto"), U.link(f)));
        if (here) this.next = row;
        this.view.append(row);
        this.anchors.push(poster);
        this.walked.push(!!f.watched);
      });
      const end = h("i", { class: "end" }), done = !this.next;
      this.anchors.push(end);
      this.walked.push(done);
      this.view.append(end, h("p", { class: "center strong " + (done ? "green" : "") }, done ? "¡Ruta completada!" : "Aquí acaba la ruta"));
      this.trace();
    }

    trace() {
      const wide = this.view.clientWidth, all = this.view.getBoundingClientRect();
      if (!this.anchors || !wide) return;
      this.ink.setAttribute("viewBox", `0 0 ${wide} ${all.height}`);
      this.ink.replaceChildren();
      const at = this.anchors.map((n) => {
        const r = n.getBoundingClientRect();
        return { x: r.left - all.left + r.width / 2, top: r.top - all.top, bottom: r.bottom - all.top };
      });
      const doodle = (x, y, which) => this.ink.append(svg("path", { d: DOODLES[which % 6], transform: `translate(${x} ${y})`, class: "doodle" }));
      for (let i = 1; i < at.length; i++) {
        const a = at[i - 1], b = at[i], y0 = a.bottom + 8, y1 = b.top - 8, bend = (y1 - y0) * 0.6;
        this.ink.append(svg("path", { d: `M${a.x} ${y0}C${a.x} ${y0 + bend} ${b.x} ${y1 - bend} ${b.x} ${y1}`, class: this.walked[i] ? "walked" : "ahead" }));
        // Something drawn on each side the trail leaves free.
        if (i === 1 || i === at.length - 1) continue;
        const side = Math.min(70, wide * 0.15), falls = a.x < b.x;
        doodle(falls ? wide - side : side, a.bottom + (b.top - a.bottom) * 0.15, i * 2);
        if (b.top - a.bottom > 120) doodle(falls ? side : wide - side, b.top - 20, i * 2 + 3);
      }
      this.ink.append(svg("circle", { cx: at[0].x, cy: (at[0].top + at[0].bottom) / 2, r: 5, fill: "#00e054" }));
      const end = at.at(-1), g = svg("g", { transform: `translate(${end.x} ${(end.top + end.bottom) / 2})` });
      const mark = new DOMParser().parseFromString(`<svg xmlns="http://www.w3.org/2000/svg">${this.walked.at(-1) ? CHEST : CROSS}</svg>`, "image/svg+xml");
      g.append(...[...mark.documentElement.childNodes].map((n) => document.importNode(n, true)));
      this.ink.append(g);
    }

    // Draws the trail little by little, from the start.
    draw() {
      if (matchMedia("(prefers-reduced-motion: reduce)").matches) return;
      this.ink.animate([{ clipPath: "inset(0 0 100% 0)" }, { clipPath: "inset(0 0 0 0)" }], { duration: 1800, easing: "ease-out" });
    }
  }

  // ---- The page ----

  U.Routes = class {
    constructor() {
      this.mine = h("div");
      this.results = h("div");
      this.box = h("input", { type: "search", placeholder: "Busca un director o una directora", "aria-label": "Busca un director o una directora", autocomplete: "off", oninput: () => {
        clearTimeout(this.typed);
        this.typed = setTimeout(() => this.search(), 450);
      } });
      this.home = h("div", { class: "page narrow" }, this.box, this.mine, this.results);
      this.route = h("div", { class: "page narrow" });
      this.view = h("div", {}, this.home, this.route);
      this.turn = 0;
      this.at = new Map(); // Where each route was left.
      addEventListener("lbxu-seen", () => this.work && this.draw(false));
    }

    async shown([slug]) {
      const scroller = this.view.parentElement;
      if (this.slug && this.slug !== slug && this.work) this.at.set(this.slug, this.left ?? 0);
      this.home.hidden = !!slug;
      this.route.hidden = !slug;
      if (slug) {
        if (slug !== this.slug) this.open(slug);
        return;
      }
      this.slug = this.work = null;
      U.title("Rutas de directores");
      scroller.scrollTop = 0;
      this.drawMine();
      if (!this.suggested) this.suggest();
    }

    scrolled(y) { this.left = y; }

    // ---- Choosing ----

    suggest() {
      this.suggested = true;
      const wait = (text) => { if (!this.box.value.trim()) this.results.replaceChildren(U.note(text)); };
      wait("Buscando directores para ti…");
      suggest((s, whole) => {
        this.suggestions = { ...s, whole };
        if (!this.box.value.trim()) this.drawSuggestions();
      }, (done, total) => !this.suggestions && wait(`Mirando quién dirige lo que más te gusta…\n${done} de ${total}`)).catch((e) => {
        console.error("Directores:", e);
        this.suggested = false;
        if (this.suggestions) this.suggestions.whole = true;
        else wait(`${U.trouble(e)} También puedes buscar por nombre.`);
      });
    }

    drawSuggestions() {
      const s = this.suggestions, part = (title, some) => (some.length ? [U.section(title), h("div", { class: "rows" }, some.map((d) => this.row(d)))] : []);
      if (!s) return;
      this.results.replaceChildren(...part("Por lo que más te gusta", s.liked.slice(0, 6)), ...part(s.popular ? "Para empezar" : "Para descubrir", s.fresh),
        ...(s.whole ? [] : [U.note("Buscando otros para descubrir…")]), ...part("También de tu gusto", s.liked.slice(6)));
    }

    async search() {
      const text = this.box.value.trim(), turn = ++this.turn;
      this.drawMine();
      if (text.length < 2) {
        if (this.suggestions) this.drawSuggestions();
        return;
      }
      this.results.replaceChildren(U.note("Buscando…"));
      let found = [], wrong = null;
      try {
        found = (await U.searchPeople(text)).filter((p) => p.directs);
      } catch (e) {
        wrong = e;
      }
      if (turn !== this.turn) return;
      const guess = U.plain(text).replaceAll(" ", "-"); // Their address is nearly always their name.
      if (found.length) this.results.replaceChildren(U.section("Resultados"), h("div", { class: "rows" }, found.slice(0, 20).map((d) => this.row(d))));
      else this.results.replaceChildren(U.note(wrong ? U.trouble(wrong) : "Nadie que dirija sale con ese nombre en la búsqueda de Letterboxd."),
        U.section("Probar con el nombre tal cual"), h("div", { class: "rows" }, this.row({ slug: guess, name: text })));
    }

    async drawMine() {
      const all = this.box.value.trim() ? [] : await this.saved();
      this.mine.replaceChildren(...(all.length ? [U.section("Tus rutas"), h("div", { class: "rows" }, all.map((r) => this.row({ ...r, slug: r.id, note: r.seen >= r.of ? "Ruta completada" : `${r.seen} de ${r.of} paradas` }, async () => {
        await this.keep((await this.saved()).filter((x) => x.id !== r.id));
        this.drawMine();
      })))] : []));
    }

    row(d, remove) {
      return h("div", { class: "person" }, h("a", { href: "#utilidades/directores/" + d.slug }, this.photo(d), h("span", {}, h("b", {}, d.name), d.note && h("small", {}, d.note))),
        remove ? h("button", { type: "button", class: "x", "aria-label": "Quitar la ruta de " + d.name, onclick: remove }, "×") : h("span", { class: "arrow", "aria-hidden": "true" }, "›"));
    }

    // Their picture in a circle, or their initials.
    photo(d) {
      const box = h("span", { class: "photo", "aria-hidden": "true" }, d.name.split(" ").filter(Boolean).slice(0, 2).map((w) => [...w][0]).join(""));
      if (d.photo) {
        const img = h("img", { alt: "" });
        img.onload = () => box.append(img);
        img.src = d.photo;
      }
      return box;
    }

    // ---- A route ----

    async open(slug) {
      this.slug = slug;
      this.work = this.trail = null;
      const say = (...what) => this.slug === slug && this.route.replaceChildren(h("div", { class: "waiting" }, ...what)), note = U.note("Trazando la ruta…");
      U.title("Rutas de directores");
      say(note);
      this.view.parentElement.scrollTop = 0;
      try {
        const w = await work(slug, (done, total) => { note.textContent = `Trazando la ruta…\n${done} de ${total} películas`; });
        if (this.slug !== slug) return;
        if (!w.films.length) {
          say(U.note("Letterboxd no tiene largometrajes suyos ya estrenados."));
          return;
        }
        this.work = w;
        w.name ||= slug.replaceAll("-", " ");
        this.size = (await this.saved()).find((r) => r.id === slug)?.size || 9;
        if (this.slug === slug) await this.draw(true);
      } catch (e) {
        console.error("Ruta:", e);
        say(U.note(e.code === "404" ? "Letterboxd no tiene a nadie que dirija con ese nombre." : U.trouble(e)), e.code !== "404" && U.button("Volver a intentarlo", () => this.open(slug), "main"));
      }
    }

    // `first`: the trail is drawn on screen, and if they're halfway, it goes to where they are.
    async draw(first) {
      const w = this.work, saved = (await this.saved()).find((r) => r.id === w.slug)?.["why" + this.size];
      if (w !== this.work) return;
      const whole = Math.min(this.size, w.films.length);
      const stops = saved?.length === whole && new Plan(w, this.size).again(saved) || new Plan(w, this.size).build();
      const seen = stops.filter((s) => s.film.watched).length, scroller = this.view.parentElement;
      U.title(w.name);
      await this.save(stops, seen);
      if (w !== this.work) return;
      if (!this.trail) {
        this.trail = new Trail();
        this.head = h("header", { class: "who" });
        this.after = h("section", { class: "after" });
        this.route.replaceChildren(this.head, this.trail.view, this.after);
        this.next(stops);
      }
      this.drawHead(stops.length, seen);
      this.trail.show(stops);
      if (!first) return;
      const left = this.at.get(w.slug);
      if (left) scroller.scrollTop = left;
      else if (seen && this.trail.next) this.trail.next.scrollIntoView({ block: "center" });
      else this.trail.draw();
    }

    // The director, how far they've got, and how long the route is.
    drawHead(stops, seen) {
      const w = this.work, n = w.films.length, about = w.facts.about();
      this.head.replaceChildren(this.photo(w), h("h2", {}, w.name),
        h("p", {}, n === 1 ? "Solo tiene un largometraje" : stops === n ? `Sus ${n} largometrajes, en orden de ruta` : `${stops} paradas para conocer sus ${n} largometrajes`));
      if (about) this.head.append(h("p", { class: "soft" }, about));
      if (seen) this.head.append(h("p", { class: "green" }, seen === stops ? "Las has visto todas" : `Has visto ${seen} de ${stops}`));
      if (n > 5) this.head.append(h("div", { class: "chips center" }, SIZES.filter((_, i) => !i || n > SIZES[i - 1][0]).map(([size, name]) =>
        U.chip(n <= size ? `Todas (${n})` : `${name} (${size})`, Math.min(this.size, n) === Math.min(size, n), async () => {
          this.size = size;
          await this.draw(false);
          this.trail?.draw();
        }))));
    }

    async next(stops) {
      const w = this.work, place = this.after;
      place.replaceChildren(h("p", { class: "note center", role: "status" }, "Buscando qué ver después…"));
      let n = null;
      try {
        n = await next(w, stops);
      } catch (e) {
        console.error("Después:", e);
        place.replaceChildren(h("p", { class: "note center" }, "No se ha podido buscar qué ver después."), h("div", { class: "chips center" }, U.chip("Probar otra vez", null, () => this.next(stops))));
        return;
      }
      place.replaceChildren();
      if (!n.films.length && !n.directors.length) return;
      place.append(h("h2", {}, "Después de " + w.name));
      if (n.films.length) place.append(U.section("Películas de su órbita"), h("div", { class: "films" }, n.films.map(({ film, why }) => U.card(film, (line, words) => {
        line([film.year, U.by(film)].filter(Boolean).join(" · "), "soft");
        line(why, "why");
        words.append(U.link(film));
      }))));
      if (n.directors.length) place.append(U.section("Tu próxima ruta"), h("div", { class: "rows" }, n.directors.map((d) => this.row(d))));
    }

    // ---- What's remembered ----

    key() { return "routes:" + (U.me()?.user || ""); }
    async saved() { return await U.store.get(this.key()) || []; } // The last one opened, first.
    keep(all) { return U.store.set(this.key(), all.slice(0, KEPT)); }

    async save(stops, seen) {
      const w = this.work, all = await this.saved(), old = all.find((r) => r.id === w.slug) || {};
      const r = { ...old, id: w.slug, name: w.name, photo: w.photo, size: this.size, seen, of: stops.length };
      if (w.told) r["why" + this.size] = stops.map((s) => [s.film.slug, s.stage]); // Otherwise it chooses again next time, knowing more.
      await this.keep([r, ...all.filter((x) => x.id !== w.slug)]);
    }
  };
})();
