// "¿Qué vemos?": where the films come from (a watchlist, what several have in common, recommendations or films like
// one), what they have to be like, and either a roulette or the list of them.
"use strict";
(() => {
  if (U.Choose) return;
  const { h } = U;
  const MINE = 0, GROUP = 1, FOR_ME = 2, LIKE = 3;
  const DAY = 24 * 60, SHOWN = 25, MANY = 10, IDEAS = 100, FORGOTTEN = 50, SHORT = 40, SEEDS = 8, FRESH = 10 * 60e3;
  const GENRES = [["Action", "Acción"], ["Adventure", "Aventura"], ["Animation", "Animación"], ["War", "Bélica"], ["Science Fiction", "Ciencia ficción"],
    ["Comedy", "Comedia"], ["Crime", "Crimen"], ["Documentary", "Documental"], ["Drama", "Drama"], ["Family", "Familia"], ["Fantasy", "Fantasía"],
    ["History", "Historia"], ["Mystery", "Misterio"], ["Music", "Música"], ["Romance", "Romance"], ["TV Movie", "Telefilme"], ["Horror", "Terror"],
    ["Thriller", "Thriller"], ["Western", "Western"]];
  const LANGUAGES = [["", "Cualquiera"], ["es", "Español"], ["en", "Inglés"], ["fr", "Francés"], ["it", "Italiano"], ["de", "Alemán"], ["pt", "Portugués"],
    ["ja", "Japonés"], ["ko", "Coreano"], ["zh", "Chino"]];
  const LENGTHS = ["Cualquiera", "Hasta 90 min", "Hasta 2 h", "Más de 2 h"];
  const FAME = ["Todas", "Las más conocidas", "Las menos conocidas"];
  const SEEN = ["Vistas o no", "Solo sin ver", "Solo ya vistas"];
  const STARS = [0, 3, 3.5, 4];

  const genre = (g) => GENRES.find(([en]) => en === g)?.[1] || g;
  const decade = (d) => "Años " + (d < 1930 || d >= 2000 ? d : d % 100);
  const hour = (m) => `${Math.floor(m / 60) % 24}:${String(m % 60).padStart(2, "0")}`;
  const between = (from, to) => ((to - from) % DAY + DAY) % DAY;
  const count = (n) => (n === 1 ? "1 película" : `${n} películas`);
  const now = () => new Date().getHours() * 60 + new Date().getMinutes();
  const none = () => ({ with: new Set(), without: new Set(), decades: new Set(), length: 0, fame: 0, rating: 0, seen: 0, language: "", released: true });

  // A film with its poster on the left. `fill` gets the column of words; called again once its page is read.
  U.card = (f, fill, options) => {
    const words = h("div", { class: "words" });
    const line = (text, more = "") => text && words.append(h("p", { class: more }, text));
    const draw = () => {
      words.replaceChildren(h("b", {}, f.name));
      fill(line, words);
    };
    draw();
    const card = h("article", { class: "film" }, U.poster(f, options), words);
    if (!f.loaded) U.whenSeen(card, () => U.full(f.slug).then(draw, () => null));
    return card;
  };
  U.facts = (f) => [f.year || "", f.minutes ? U.time(f.minutes) : ""].filter(Boolean).join(" · ");

  // ---- Watchlists ----

  const kept = new Map(); // Address -> what it had, for a while.
  function films(path, progress) {
    const old = kept.get(path);
    if (old && Date.now() - old.at < FRESH) return old.job;
    const job = U.list(path, 200, progress).then((all) => all.map((x) => x.film));
    kept.set(path, { at: Date.now(), job });
    job.catch(() => kept.delete(path));
    return job;
  }

  // How many films, from the start of a list in order, pass `test`. Reads the page of a few of them, not of all.
  async function cut(list, test) {
    let low = 0, high = list.length;
    while (low < high) {
      const middle = (low + high) >> 1;
      let verdict = null;
      // Some don't say it, or can't be read: the next ones are nearly the same.
      for (let i = middle; i < Math.min(high, middle + 4) && verdict == null; i++) verdict = test(await U.full(list[i].slug, true).catch(() => ({})));
      if (verdict) low = middle + 1;
      else high = middle;
    }
    return low;
  }

  const spoken = new Map(); // Film -> languages, from Wikidata.
  async function speaking(list, language) {
    const left = list.filter((f) => !spoken.has(f.slug));
    for (let i = 0; i < left.length; i += 400) {
      const part = left.slice(i, i + 400), rows = await U.ask("languages", { slugs: part.map((f) => f.slug) });
      for (const f of part) spoken.set(f.slug, new Set());
      for (const { s, c } of rows) spoken.get(s)?.add(c);
    }
    return list.filter((f) => spoken.get(f.slug).has(language) || f.language === language);
  }

  // What passes the filters in someone's watchlist. Letterboxd's own filters and orders do most of it.
  async function watchlist(m, f, room, say) {
    const home = `/${m.user}/watchlist/`;
    let all = await films(home, (done, total) => say(`Leyendo la watchlist de ${m.name}…\n${done}${total > done ? ` de ${total}` : ""} películas`));
    if (!all.length) return all;
    const keep = (some) => {
      const slugs = new Set(some.map((x) => x.slug));
      all = all.filter((x) => slugs.has(x.slug));
    };
    const drop = (some) => {
      const slugs = new Set(some.map((x) => x.slug));
      all = all.filter((x) => !slugs.has(x.slug));
    };
    say("Mirando cuáles pasan los filtros…");
    const inGenre = (g) => films(`${home}genre/${g.toLowerCase().replaceAll(" ", "-")}/`);
    if (f.released) drop(await films(`${home}upcoming/`).catch(() => []));
    if (f.decades.size) all = all.filter((x) => f.decades.has(Math.floor(x.year / 10) * 10));
    if (f.with.size) keep((await Promise.all([...f.with].map(inGenre))).flat());
    if (f.without.size) drop((await Promise.all([...f.without].map(inGenre))).flat());
    if (f.seen) all = all.filter((x) => !!x.watched === (f.seen === 2));
    if (f.fame) {
      const order = await films(`${home}by/popular/`), half = Math.ceil(order.length / 2);
      keep(f.fame === 1 ? order.slice(0, half) : order.slice(half));
    }
    if (f.language && all.length) all = await speaking(all, f.language);
    if ((f.length || room >= 0) && all.length) {
      const order = (await films(`${home}by/shortest/`)).filter((x) => all.includes(x));
      const least = Math.max(f.length === 3 ? 121 : 1, room > 60 ? SHORT : 1);
      const most = Math.min(f.length === 1 ? 90 : f.length === 2 ? 120 : Infinity, room >= 0 ? room : Infinity);
      const upTo = (m) => cut(order, (x) => (x.minutes ? x.minutes <= m : null));
      const from = least > 1 ? await upTo(least - 1) : 0, to = most < Infinity ? await upTo(most) : order.length;
      // Those without a length are known by now only if their page has been read.
      keep(order.slice(from, to).filter((x) => !x.loaded || x.minutes > 0 && x.minutes >= least && x.minutes <= most));
    }
    if (f.rating && all.length) {
      const order = (await films(`${home}by/rating/`)).filter((x) => all.includes(x)), least = STARS[f.rating];
      keep(order.slice(0, await cut(order, (x) => (x.rating ? x.rating >= least : null))));
    }
    return all;
  }

  // ---- Recommendations ----

  // What Letterboxd says is like each of `seeds`, together: the more of them a film is like, and the closer, the higher.
  async function like(seeds) {
    const out = new Set(seeds.map((s) => s.slug)), all = new Map();
    let wrong = null;
    const lists = await Promise.all(seeds.map((s) => U.similar(s.slug).catch((e) => {
      wrong = e;
      return [];
    })));
    lists.forEach((list, n) => list.forEach((f, i) => {
      if (f.watched || out.has(f.slug)) return;
      const idea = all.get(f) || { film: f, because: [], score: 0, closest: 0 }, close = 1 - 0.7 * i / list.length;
      all.set(f, idea);
      idea.score += close;
      if (close > idea.closest) {
        idea.because.unshift(seeds[n].name);
        idea.closest = close;
      } else idea.because.push(seeds[n].name);
    }));
    if (!all.size && wrong) throw wrong;
    return [...all.values()].sort((a, b) => b.score - a.score);
  }

  const used = new Set(); // Favourites already asked about: "other ideas" starts from others.
  async function forMe() {
    const loved = await U.loved();
    if (!loved.length) return null;
    let left = loved.filter((f) => !used.has(f.slug));
    if (left.length < SEEDS) {
      used.clear();
      left = loved;
    }
    const seeds = U.shuffle(left.slice(0, 40)).slice(0, SEEDS);
    seeds.forEach((f) => used.add(f.slug));
    return like(seeds);
  }

  // Those only need their page read when something has to be known about them.
  async function narrow(ideas, f, room, say) {
    const year = new Date().getFullYear();
    let some = ideas.filter(({ film }) => (!f.decades.size || f.decades.has(Math.floor(film.year / 10) * 10)) && (!f.released || film.year && film.year <= year));
    if (f.with.size || f.without.size || f.length || f.rating || f.language || room >= 0) {
      some = some.slice(0, IDEAS);
      await U.each(some, ({ film }) => U.full(film.slug, true), (done, total) => say(`Mirando cuáles pasan los filtros…\n${done} de ${total}`));
      some = some.filter(({ film: x }) => x.loaded && (!f.with.size || x.genres.some((g) => f.with.has(g))) && !x.genres.some((g) => f.without.has(g))
        && (!f.language || x.language === f.language) && x.rating >= STARS[f.rating]
        && (!f.length || x.minutes && (f.length === 1 ? x.minutes <= 90 : f.length === 2 ? x.minutes <= 120 : x.minutes > 120))
        && (room < 0 || x.minutes && x.minutes <= room && (x.minutes >= SHORT || room <= 60)));
    }
    return some.slice(0, IDEAS);
  }

  // ---- The reel ----

  // A strip of posters that runs and slows down until the chosen one is in the middle.
  class Reel {
    constructor() {
      this.view = h("div", { class: "reel", role: "img", "aria-label": "Ruleta" });
      this.strip = [];
      this.at = 2;
      new ResizeObserver(() => this.place()).observe(this.view);
    }

    fill(films) {
      const old = this.cells || new Map();
      this.strip = films;
      this.cells = new Map(films.map((f, i) => [i, old.get(i)?.film === f ? old.get(i) : null]));
      this.view.replaceChildren();
      for (const [i, f] of films.entries()) {
        const box = U.poster(f, { link: false });
        this.cells.set(i, { film: f, box });
        this.view.append(box);
      }
      this.place();
    }

    some() { return this.pool[Math.floor(Math.random() * this.pool.length)]; }

    idle(pool) {
      cancelAnimationFrame(this.run);
      this.run = 0;
      this.pool = U.shuffle(pool).slice(0, 14); // Posters of a few films are enough to go by.
      this.landed = false;
      this.at = 2;
      this.fill(Array.from({ length: 5 }, (_, i) => this.pool[i % this.pool.length]));
    }

    spin(chosen, then) {
      const from = Math.max(0, Math.round(this.at) - 2), strip = this.strip.slice(from, from + 5), start = Math.round(this.at) - from;
      while (strip.length < start + 28) strip.push(this.some());
      const target = strip.length;
      strip.push(chosen, this.some(), this.some());
      this.landed = false;
      this.at = start;
      this.fill(strip);
      const long = matchMedia("(prefers-reduced-motion: reduce)").matches ? 1 : 3600, began = performance.now();
      const step = (t) => {
        const p = Math.max(0, Math.min(1, (t - began) / long));
        this.at = start + (target - start) * (1 - (1 - p) ** 4);
        this.landed = p === 1;
        this.place();
        this.run = p < 1 ? requestAnimationFrame(step) : 0;
        if (p === 1) {
          this.view.setAttribute("aria-label", "Ha salido " + chosen.name);
          then();
        }
      };
      this.run = requestAnimationFrame(step);
    }

    place() {
      const wide = this.view.clientWidth, w = Math.min(wide * 0.4, 190), gap = 12;
      if (!wide) return;
      this.view.style.height = `${w * 1.5 + 10}px`;
      for (const [i, { box }] of this.cells || []) {
        const away = i - this.at, x = wide / 2 + away * (w + gap) - w / 2, off = Math.min(1, Math.abs(away));
        const out = x > wide + w || x < -2 * w;
        box.style.visibility = out ? "hidden" : "";
        if (out) continue;
        box.style.width = w + "px";
        box.style.transform = `translate(${x}px, 5px) scale(${1 - 0.18 * off})`;
        box.style.opacity = 1 - off * (this.landed ? 0.65 : 0.35);
        box.classList.toggle("won", this.landed && off < 0.01);
      }
    }
  }

  // ---- The page ----

  U.Choose = class {
    constructor() {
      this.source = MINE;
      this.alone = [];
      this.crew = [];
      this.filters = none();
      this.start = this.end = -1; // Minutes from midnight. Start -1 is now, end -1 is no hurry.
      this.amount = 1;
      this.least = this.turn = 0;
      this.rolled = new Set(); // Not picked again until all the others have been.
      this.pool = [];
      this.who = new Map();
      this.why = new Map();
      this.list = this.old = this.ready = false;
      this.problem = "";
      const row = (more = "") => h("div", { class: "chips " + more });
      this.sources = row();
      this.people = row();
      this.levels = row();
      this.time = U.button("", () => this.openTime());
      this.filter = U.button("Filtros", () => this.openFilters());
      this.summary = h("p", { class: "summary" });
      this.status = h("p", { class: "note center", role: "status" });
      this.modes = row("center");
      this.reel = new Reel();
      this.amounts = row("center");
      this.go = U.button("Girar la ruleta", () => this.spin(), "main big");
      this.picks = h("div", { class: "films" });
      this.roulette = h("div", { class: "roulette" }, this.reel.view, this.amounts, this.go, this.picks);
      this.rows = h("div", { class: "films" });
      this.view = h("div", { class: "page" }, h("div", { class: "panel" }, this.sources, this.people, this.levels, h("div", { class: "row" }, this.time, this.filter), this.summary),
        this.status, this.modes, this.roulette, this.rows);
      addEventListener("lbxu-seen", () => this.ready && (this.picks.childElementCount ? this.drawPicks() : this.recount()));
      this.drawAmounts();
    }

    async shown() {
      if (this.started) {
        if (this.end >= 0 && this.start < 0 && this.ready && !this.reel.run && this.room() > 16 * 60) { // "Now" has moved past it.
          this.end = -1;
          this.load();
        }
        return;
      }
      this.started = true;
      const me = U.me();
      this.crew = await U.store.get("group") || [];
      if (me) {
        this.alone.push(me);
        if (!this.crew.length) this.crew.push(me);
      }
      this.load();
    }

    get members() { return this.source === GROUP ? this.crew : this.alone; }
    get watchlists() { return this.source === MINE || this.source === GROUP; }
    get own() { return this.source === MINE && this.alone[0] && this.alone[0].user === U.me()?.user; }
    from() { return this.start < 0 ? now() : this.start; }
    room() { return this.end < 0 ? -1 : between(this.from(), this.end); }

    // ---- Reading ----

    async load() {
      const turn = ++this.turn, me = U.me(), f = this.filters, room = this.room(), members = [...this.members];
      const say = (text) => { if (turn === this.turn) this.status.textContent = text; };
      this.ready = false;
      this.problem = "";
      this.lists = new Map();
      this.rolled.clear();
      this.picks.replaceChildren();
      this.why = new Map();
      this.recount();
      if (this.watchlists && !members.length) {
        say("Elige de quién es la watchlist.");
        return;
      }
      say(this.watchlists ? "Leyendo…" : "Buscando películas para ti…");
      const seen = U.seen().catch(() => null); // Who's seen what. Without it there's still the rest.
      if (!this.watchlists || f.seen) await seen;
      if (this.watchlists) {
        const problems = [];
        for (const m of members) {
          try {
            const got = await watchlist(m, f, room, say);
            if (turn !== this.turn) return;
            this.lists.set(m.user, got);
          } catch (e) {
            if (turn !== this.turn) return;
            console.error("Watchlist:", e);
            problems.push(e.code === "403" ? `La watchlist de ${m.name} es privada.` : e.code === "404" ? `Letterboxd no encuentra la watchlist de ${m.name}.` : `${m.name}: ${U.trouble(e)}`);
          }
        }
        if (this.own && this.old) await this.age(say);
        this.problem = problems.join("\n");
      } else {
        try {
          if (this.source === FOR_ME && !me) this.problem = "Inicia sesión en Letterboxd para ver tus recomendaciones.";
          else {
            const ideas = this.ideas && this.ideasOf === this.source ? this.ideas : this.source === LIKE ? await like([this.like]) : await forMe();
            if (turn !== this.turn) return;
            this.ideas = ideas;
            this.ideasOf = this.source;
            if (!ideas) this.problem = "Puntúa unas cuantas películas en Letterboxd y aquí saldrán otras parecidas. Mientras, prueba con «Parecidas a…».";
            else for (const i of await narrow(ideas, f, room, say)) this.why.set(i.film, i);
            const listed = me ? await films(`/${me.user}/watchlist/`).catch(() => []) : [];
            for (const x of listed) if (this.why.has(x)) this.why.get(x).listed = true;
          }
        } catch (e) {
          console.error("Recomendaciones:", e);
          this.problem = U.trouble(e);
        }
      }
      if (turn !== this.turn) return;
      this.ready = true;
      this.least = 0;
      this.recount();
      seen.then(() => turn === this.turn && !this.reel.run && !this.picks.childElementCount && this.list && this.drawRows());
    }

    // The order the member added them in, the first ones first.
    async age(say) {
      say("Mirando cuáles llevan más tiempo…");
      try {
        this.oldest = new Map((await films(`/${this.alone[0].user}/watchlist/by/added-earliest/`)).map((f, i) => [f, i]));
      } catch {
        this.old = false;
      }
    }

    // ---- What can come up ----

    recount() {
      const group = this.source === GROUP, readable = this.lists?.size || 0;
      this.who = new Map();
      this.shownRows = SHOWN;
      let all = [...this.why.keys()];
      if (this.watchlists) {
        for (const m of this.members) for (const f of this.lists?.get(m.user) || []) this.who.set(f, [...(this.who.get(f) || []), m]);
        all = [...this.who.keys()];
      }
      this.levels.replaceChildren();
      if (group) {
        const shared = (n) => all.filter((f) => this.who.get(f).length >= n).sort((a, b) => this.who.get(b).length - this.who.get(a).length);
        if (readable < 2) all = [];
        else {
          for (let n = readable; n >= 2; n--) {
            const size = shared(n).length;
            if (!this.least && (size || n === 2)) this.least = n; // As shared as possible, to begin with.
            this.levels.append(U.chip(`${n === readable ? "En todas" : "Al menos en " + n} (${size})`, this.least === n, () => {
              this.least = n;
              this.changed();
            }));
          }
          all = shared(this.least);
        }
      }
      if (this.own && this.old && this.oldest) {
        const age = (f) => this.oldest.get(f) ?? Infinity;
        all.sort((a, b) => age(a) - age(b));
        if (!this.list) all = all.filter((f) => !f.watched || this.filters.seen === 2).slice(0, FORGOTTEN);
      }
      this.pool = all;
      this.drawTop();
      const s = this.said();
      if (this.ready) {
        const narrowed = s || this.end >= 0, n = all.length;
        const text = group && this.members.length < 2 ? "Añade al menos a otra persona para ver qué tenéis en común."
          : group && readable < 2 || this.problem && !n ? ""
            : !n && narrowed ? (this.end < 0 ? "Ninguna película pasa los filtros." : `Ninguna acaba a tiempo${s ? " y pasa los filtros" : ""}.`)
              : !n ? (group ? "No tenéis ninguna película en común." : this.source === MINE ? "La watchlist está vacía." : "No ha salido ninguna película.")
                : count(n) + (this.end < 0 ? "" : n === 1 ? " que acaba a tiempo" : " que acaban a tiempo");
        this.status.textContent = [this.problem, text].filter(Boolean).join("\n");
      }
      const some = all.length > 0;
      this.modes.hidden = !some;
      const mode = (label, which) => U.chip(label, this.list === which, () => {
        this.list = which;
        this.changed();
      });
      this.modes.replaceChildren(mode("Ruleta", false), mode("Lista", true),
        ...(this.own ? [U.chip((this.old ? "✓ " : "") + "Las más olvidadas", this.old, async () => {
          this.old = !this.old;
          if (this.old && !this.oldest) await this.age((t) => { this.status.textContent = t; });
          this.changed();
        })] : []),
        ...(this.source === FOR_ME ? [U.chip("Otras ideas", null, () => {
          this.ideas = null;
          this.load();
        })] : []));
      this.go.textContent = "Girar la ruleta";
      this.roulette.hidden = !some || this.list;
      if (some && !this.list) this.reel.idle(all);
      this.drawRows();
    }

    changed() {
      this.rolled.clear();
      this.picks.replaceChildren();
      this.recount();
    }

    to(source) {
      this.source = source;
      this.ideas = null;
      this.load();
    }

    drawTop() {
      const source = (label, which) => U.chip(label, this.source === which, () => this.source !== which && this.to(which));
      this.sources.replaceChildren(source("Mi watchlist", MINE), source("En grupo", GROUP), source("Para mí", FOR_ME),
        U.chip(this.like ? "Parecidas a " + this.like.name : "Parecidas a…", this.source === LIKE, () => this.openFilms()));
      const group = this.source === GROUP;
      this.people.hidden = !this.watchlists;
      this.people.replaceChildren(...this.members.map((m) => U.chip(m.name + (group ? "  ✕" : "  ▾"), null, () => {
        if (!group) {
          this.openPeople();
          return;
        }
        this.crew = this.crew.filter((x) => x !== m);
        this.saveGroup();
      }, this.ready && !this.lists.has(m.user) ? "bad" : "")));
      if (group ? this.members.length < MANY : !this.members.length) this.people.append(U.chip(group ? "+ Añadir a alguien" : "Elegir de quién", null, () => this.openPeople(), "add"));
      const s = this.said();
      this.filter.textContent = s ? "Cambiar filtros" : "Filtros";
      this.summary.textContent = s;
      this.summary.hidden = !s;
      this.time.textContent = this.end < 0 ? "Sin hora límite" : "Acabar a las " + hour(this.end);
      this.time.classList.toggle("set", this.end >= 0);
    }

    said() {
      const f = this.filters;
      return [...[...f.with].map(genre), ...[...f.without].map((g) => "sin " + genre(g).toLowerCase()), ...[...f.decades].sort().map(decade),
        f.length && LENGTHS[f.length], f.language && LANGUAGES.find(([c]) => c === f.language)[1], f.fame && this.watchlists && FAME[f.fame],
        f.rating && `★ ${String(STARS[f.rating]).replace(".", ",")} o más`, !f.released && "Con no estrenadas", f.seen && this.watchlists && SEEN[f.seen]].filter(Boolean).join(" · ");
    }

    saveGroup() {
      U.store.set("group", this.crew);
      this.load();
    }

    // ---- Spinning and the list ----

    drawAmounts() {
      this.amounts.replaceChildren(...[1, 3, 5].map((n) => U.chip(n === 1 ? "1 película" : n + " opciones", this.amount === n, () => {
        this.amount = n;
        this.drawAmounts();
      })));
    }

    spin() {
      if (!this.pool.length || this.reel.run) return;
      let left = U.shuffle(this.pool.filter((f) => !this.rolled.has(f)));
      if (left.length < this.amount) {
        left.push(...U.shuffle(this.pool.filter((f) => this.rolled.has(f))));
        this.rolled.clear();
      }
      this.chosen = left.slice(0, this.amount);
      this.chosen.forEach((f) => this.rolled.add(f));
      this.picks.replaceChildren();
      this.go.textContent = "Girando…";
      this.reel.spin(this.chosen[0], () => {
        this.go.textContent = "Girar otra vez";
        this.drawPicks();
        this.picks.firstChild.scrollIntoView({ block: "nearest", behavior: "smooth" });
      });
    }

    drawPicks() { this.picks.replaceChildren(...this.chosen.map((f) => this.card(f))); }

    card(f) {
      return U.card(f, (line, words) => {
        line(U.facts(f), "soft");
        line(U.by(f));
        line(f.genres.map(genre).join(", "));
        const room = this.room();
        if (room >= 0 && f.minutes) {
          const spare = room - f.minutes;
          line(`Acaba a las ${hour(this.from() + f.minutes)}${spare <= 0 ? ", justo a tiempo" : ` · te sobran ${U.time(spare)}`}`, "green");
        }
        const idea = this.why.get(f), owners = this.who.get(f);
        if (idea && this.source === FOR_ME) line(`Porque te gustó ${idea.because[0]}${idea.because.length > 1 ? ` y ${idea.because.length - 1} más` : ""}`, "soft");
        if (idea?.listed) line("Está en tu watchlist", "orange");
        if (this.source === GROUP && owners) line(owners.length === this.lists.size ? "La queréis todos" : `La quiere${owners.length > 1 ? "n" : ""} ${owners.map((m) => m.name).join(", ")}`, "orange");
        if (f.watched && U.me()) line("Ya la has visto", "green");
        words.append(U.link(f));
      });
    }

    drawRows() {
      this.rows.replaceChildren();
      if (!this.list) return;
      this.rows.append(...this.pool.slice(0, this.shownRows).map((f) => this.card(f)));
      const left = this.pool.length - this.shownRows;
      if (left > 0) this.rows.append(U.button(`Ver más (quedan ${left})`, () => {
        this.shownRows += SHOWN;
        this.drawRows();
      }, "wide"));
    }

    // ---- Time ----

    openTime() {
      let { start, end } = this;
      const from = () => (start < 0 ? now() : start), room = () => between(from(), end);
      if (end < 0) end = (from() + 120) % DAY;
      const body = h("div"), value = (m) => hour(m).padStart(5, "0");
      const read = (s) => Number(s.slice(0, 2)) * 60 + Number(s.slice(3));
      const draw = () => {
        const begin = h("input", { type: "time", value: value(from()), onchange: () => {
          if (begin.value) start = read(begin.value);
          draw();
        } });
        const finish = h("input", { type: "time", value: value(end), onchange: () => {
          if (finish.value) end = read(finish.value);
          draw();
        } });
        body.replaceChildren(h("div", { class: "clocks" },
          h("label", {}, start < 0 ? "Empiezo (ahora)" : "Empiezo", begin, start >= 0 && U.chip("Ahora", null, () => {
            start = -1;
            draw();
          })), h("label", {}, "Quiero acabar", finish)),
        h("div", { class: "chips" }, [90, 120, 150, 180].map((m) => U.chip(U.time(m), room() === m, () => {
          end = (from() + m) % DAY;
          draw();
        }))), h("p", { class: "big-note" }, room() ? "Tienes " + U.time(room()) : "Elige a qué hora quieres acabar"));
      };
      draw();
      const apply = (s, e) => {
        [this.start, this.end] = [s, e];
        dialog.close();
        this.load();
      };
      const dialog = U.dialog("¿Cuánto tiempo tienes?", body, h("div", { class: "row foot" }, U.button("Sin hora límite", () => apply(-1, -1)), U.button("Aplicar", () => apply(start, room() ? end : -1), "main")));
    }

    // ---- Filters ----

    openFilters() {
      const o = this.filters;
      let f = { ...o, with: new Set(o.with), without: new Set(o.without), decades: new Set(o.decades) };
      const body = h("div", { class: "scroll" });
      const one = (title, names, key, draw) => [U.section(title), h("div", { class: "chips" }, names.map((n, i) => U.chip(n, f[key] === i, () => {
        f[key] = i;
        draw();
      })))];
      const draw = () => {
        const decades = new Set(f.decades), at = body.scrollTop, top = new Date().getFullYear();
        for (let d = 1920; d <= top; d += 10) decades.add(d);
        body.replaceChildren(U.section("Género"), h("p", { class: "note" }, "Pulsa una vez para incluirlo y dos para quitarlo."),
          h("div", { class: "chips" }, GENRES.map(([g, name]) => {
            const yes = f.with.has(g), no = f.without.has(g);
            return U.chip((yes ? "✓ " : no ? "✕ " : "") + name, yes, () => {
              if (f.with.delete(g)) f.without.add(g);
              else if (!f.without.delete(g)) f.with.add(g);
              draw();
            }, no ? "bad" : "");
          })),
          ...one("Duración", LENGTHS, "length", draw),
          U.section("Década"), h("div", { class: "chips" }, [...decades].sort((a, b) => b - a).map((d) => U.chip(decade(d), f.decades.has(d), () => {
            if (!f.decades.delete(d)) f.decades.add(d);
            draw();
          }))),
          U.section("Idioma original"), h("div", { class: "chips" }, LANGUAGES.map(([code, name]) => U.chip(name, f.language === code, () => {
            f.language = code;
            draw();
          }))),
          ...(this.watchlists ? one("Popularidad", FAME, "fame", draw) : []),
          ...one("Nota media en Letterboxd", ["Cualquiera", "★ 3 o más", "★ 3,5 o más", "★ 4 o más"], "rating", draw),
          ...(this.watchlists && U.me() ? one("¿Las has visto?", SEEN, "seen", draw) : []), // Recommendations are never ones you've seen.
          U.section("Otros"), h("div", { class: "chips" }, U.chip((f.released ? "✓ " : "") + "Solo estrenadas", f.released, () => {
            f.released = !f.released;
            draw();
          })));
        body.scrollTop = at;
      };
      draw();
      const dialog = U.dialog("Filtros", body, h("div", { class: "row foot" }, U.button("Borrar", () => {
        f = none();
        draw();
      }), U.button("Aplicar", () => {
        this.filters = f;
        dialog.close();
        this.load();
      }, "main")));
    }

    // ---- Choosing people and films ----

    // A box to search from. `near`: what there is before searching; `find`: asks Letterboxd; `row`: how each one looks.
    search(title, hint, near, find, row) {
      const note = h("p", { class: "note", role: "status" }), list = h("div", { class: "results scroll" });
      let turn = 0;
      const local = () => {
        turn++;
        const { text, some } = near(box.value.trim().toLowerCase());
        note.textContent = text;
        list.replaceChildren(...some.map((x) => row(x, dialog)));
      };
      const box = h("input", { type: "search", placeholder: hint, "aria-label": hint, autocomplete: "off", oninput: () => local() });
      const form = h("form", { class: "row", onsubmit: async (e) => {
        e.preventDefault();
        const text = box.value.trim().replace(/^@/, ""), mine = ++turn;
        if (!text) return;
        note.textContent = "Buscando…";
        list.replaceChildren();
        let got = null;
        try {
          got = await find(text);
        } catch (e) {
          if (mine === turn) note.textContent = U.trouble(e);
          return;
        }
        if (mine !== turn) return;
        note.textContent = got.length ? "Resultados en Letterboxd" : "No hay nada con ese nombre.";
        list.replaceChildren(...got.map((x) => row(x, dialog)));
      } }, box, h("button", { type: "submit", class: "button main" }, "Buscar"));
      const dialog = U.dialog(title, form, note, list);
      local();
      box.focus();
      return local;
    }

    openPeople() {
      const group = this.source === GROUP, me = U.me(), known = me ? [me] : [];
      const again = this.search(group ? "Añadir a alguien" : "¿De quién es la watchlist?", "Nombre o usuario de Letterboxd", (text) => {
        const some = known.filter((m) => `${m.name} ${m.user}`.toLowerCase().includes(text) && !(group && this.crew.some((x) => x.user === m.user)));
        return { some, text: some.length ? "Tú y la gente a la que sigues" : "Pulsa Buscar para encontrar a cualquiera en Letterboxd." };
      }, async (text) => {
        const got = await U.searchMembers(text).catch((e) => {
          if (e.code === "robot" || !/^\w{2,15}$/.test(text)) throw e;
          return [];
        });
        // Whoever has exactly that name, even if the search doesn't find them.
        if (/^\w{2,15}$/.test(text) && !got.some((m) => m.user.toLowerCase() === text.toLowerCase())) got.push({ user: text, name: text });
        return got.filter((m) => !(group && this.crew.some((x) => x.user === m.user)));
      }, (m, dialog) => h("button", { type: "button", class: "result", onclick: () => {
        dialog.close();
        if (group) {
          this.crew.push(m);
          this.saveGroup();
        } else {
          this.alone = [m];
          this.load();
        }
      } }, h("b", {}, m.name), h("small", {}, "@" + m.user)));
      if (me) U.following(me.user).then((got) => {
        known.push(...got);
        again();
      }, () => null);
    }

    async openFilms() {
      const loved = await Promise.race([U.loved().catch(() => []), U.sleep(400).then(() => [])]);
      this.search("Parecidas a…", "Nombre de la película", (text) => {
        const some = (text ? loved.filter((f) => f.name.toLowerCase().includes(text)) : loved).slice(0, 20);
        return { some, text: some.length ? "O una de las que mejor has puntuado" : "Escribe un título y pulsa Buscar." };
      }, U.searchFilms, (f, dialog) => U.card(f, (line) => {
        line(U.facts(f), "soft");
        line(U.by(f));
      }, { action: () => pick(f, dialog) }));
      const pick = (f, dialog) => {
        dialog.close();
        this.like = f;
        this.to(LIKE);
      };
    }
  };
})();
