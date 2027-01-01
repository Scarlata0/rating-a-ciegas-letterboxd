// What each film of a director adds to getting to know them: who they first worked with there, what it won, what it's
// about, what they had never done before. It all comes from Letterboxd's page of the film or from Wikidata; what isn't
// known for sure isn't said. Never mentions ratings or how popular a film is.
"use strict";
(() => {
  if (U.Facts) return;
  const ROLES = ["writers", "actors", "composers", "camera"], WRITER = 0, ACTOR = 1, COMPOSER = 2, CAMERA = 3;
  const up = (s) => s.charAt(0).toUpperCase() + s.slice(1);
  const two = (list) => list.slice(0, 2).join(" y ");

  // ---- Wikidata ----

  const SUBJECTS = ("la pena de muerte|la venganza|el espionaje|la soledad|la fe|la duda|el crimen organizado|la vejez|la muerte|la maternidad"
    + "|el duelo|la locura|la infancia|la familia|la esclavitud|la amistad|el alcoholismo|la prostitución|la madurez|el matrimonio|la memoria|la pobreza"
    + "|la corrupción|la corrupción política|la censura|la religión|el racismo|la inmigración|la emigración|el exilio|la culpa|la identidad|el poder|la justicia"
    + "|la guerra|el amor|el adulterio|la adolescencia|la homosexualidad|la dictadura|el fascismo|el nazismo|el Holocausto|la bomba atómica|la mafia|el boxeo"
    + "|la música|el teatro|la ecología|la inteligencia artificial|la vida extraterrestre|la invasión extraterrestre|el viaje a través del tiempo|el terrorismo"
    + "|la burocracia|la clase social|el feminismo|la creatividad|la crisis existencial|la decadencia|la represión|la honra|el honor|la redención|la obsesión"
    + "|la amnesia|la acrofobia|el secuestro|la rivalidad|el sueño|la industria cinematográfica|la violencia|la verdad|la incomunicación|la burguesía"
    + "|la guerra civil española|la guerra civil estadounidense|la conquista del Oeste|el periodismo|el perdón|la pérdida|la ambición|el colonialismo").split("|");

  // With its article, or null if it wouldn't read well or says too much of the plot.
  function subject(label) {
    const known = SUBJECTS.find((s) => s.slice(3).toLowerCase() === label.toLowerCase());
    if (known) return known;
    if (label === "luto") return "el duelo";
    if (label === "tercera edad") return "la vejez";
    if (/^(relación padres-hijos|relación familiar|familia disfuncional)$/.test(label)) return "la familia";
    return /^(Primera |Segunda )?[Gg]uerra (Mundial|Fría|de(l)? [A-ZÁÉÍÓÚ][^ ]+)$/.test(label) ? "la " + label : null;
  }

  const PRIZES = ["óscar ", "premio goya ", "globo de oro ", "premio bafta ", "bafta ", "césar ", "premio del cine europeo ", "premio del festival de cannes ",
    "premio césar ", "david de donatello ", "david di donatello ", "gran premio del jurado", "gran premio del festival", "premio del jurado",
    "gran premio (festival de cannes)", "oso de plata", "león de plata", "premio a la mejor dirección", "premio al mejor director",
    "premio a la mejor actriz (", "premio al mejor actor (", "premio al mejor guion (", "premio a la mejor interpretación"];

  // Only the prizes many people know, and not the technical ones. Null for the others.
  function prize(label, won, who) {
    const s = label.replace(/^Anexo: */, "").replace(/^premio/, "Premio").replace("Oscar ", "Óscar ").trim(), low = s.toLowerCase();
    if (low.includes("honor") || low.includes("animad") && !low.includes("película")) return null;
    const top = /^(palma de oro|león de oro|oso de oro|concha de oro)$/.test(low);
    if (!top && !PRIZES.some((k) => low.startsWith(k))) return null;
    const film = low.includes("película"), hand = low.includes("director") || low.includes("dirección") && !/artística|fotografía/.test(low);
    const script = /guion|argumento/.test(low), acting = /actor|actriz|interpretación/.test(low), plain = /^(gran premio|premio del jurado|oso de plata|león de plata)/.test(low);
    if (!top && !film && !hand && !script && !acting && !plain) return null;
    const oscar = low.startsWith("óscar");
    if (!won && !(top || oscar && (film || hand || script))) return null;
    const worth = (top ? 1.1 : film ? 1 : hand ? 0.9 : script ? 0.75 : acting ? 0.7 : 0.8) - (oscar || top ? 0 : 0.12) - (won ? 0 : 0.4);
    if (!won && top) return low.startsWith("palma") ? { text: `Compitió por la ${s} en Cannes.`, worth } : null;
    return { text: won ? `Ganó ${/^(palma|concha)/.test(low) ? "la" : "el"} ${s}${who && acting ? " para " + who : ""}.` : `Candidata al ${s}.`, worth };
  }

  // Prizes, subjects and what some films are based on, kept with each film. Only their public numbers are sent.
  U.wikidata = async (films) => {
    const left = films.filter((f) => f.imdb && !f.prizes), by = new Map(left.map((f) => [f.imdb, f]));
    if (!left.length) return;
    const rows = await U.ask("facts", { ids: [...by.keys()] });
    for (const f of left) [f.prizes, f.subjects, f.sources] = [[], [], []];
    for (const { i, k, l, w } of rows) {
      const f = by.get(i);
      if (!f) continue;
      if (k === "about") {
        const said = subject(l);
        if (said && !f.subjects.includes(said)) f.subjects.push(said);
      } else if (k === "from") {
        if (!f.sources.includes(l)) f.sources.push(l);
      } else {
        const p = prize(l, k === "won", w);
        if (p && !f.prizes.some((x) => x.text === p.text)) f.prizes.push(p);
      }
    }
  };

  // ---- What there is to say ----

  const GENRES = [ // In English, whether it's feminine, singular, plural.
    ["Action", true, "película de acción", "películas de acción"], ["Adventure", true, "película de aventuras", "películas de aventuras"],
    ["Animation", true, "película de animación", "películas de animación"], ["Comedy", true, "comedia", "comedias"],
    ["Crime", true, "película criminal", "películas criminales"], ["Documentary", false, "documental", "documentales"], ["Drama", false, "drama", "dramas"],
    ["Family", true, "película familiar", "películas familiares"], ["Fantasy", true, "película fantástica", "películas fantásticas"],
    ["History", true, "película histórica", "películas históricas"], ["Horror", true, "película de terror", "películas de terror"],
    ["Music", true, "película musical", "películas musicales"], ["Mystery", true, "película de misterio", "películas de misterio"],
    ["Romance", true, "película romántica", "películas románticas"], ["Science Fiction", true, "película de ciencia ficción", "películas de ciencia ficción"],
    ["Thriller", false, "thriller", "thrillers"], ["War", true, "película bélica", "películas bélicas"], ["Western", false, "wéstern", "wésterns"]];
  const LOOSE = ["Action", "Adventure", "History", "Family", "Romance", "Mystery", "Music"]; // Put on nearly anything.
  const THEMES = [ // Words in Letterboxd's own themes, and how to say them.
    ["politic", "la política"], ["faith", "la fe y la religión"], ["religio", "la fe y la religión"], ["coming of age", "hacerse mayor"],
    ["racism", "el racismo y la lucha por la justicia"], ["satire", "la sátira"], ["gangster", "el mundo de los gánsteres"], ["family", "la familia"],
    ["marriage", "el matrimonio"], ["poverty", "la pobreza"], ["apocalypse", "el fin del mundo"], ["murder myster", "el asesinato y su misterio"],
    ["war ", "la guerra"], ["childhood", "la infancia"]];

  const add = (map, key) => key && map.set(key, (map.get(key) || 0) + 1);
  const top = (map) => [...map].reduce((a, b) => (b[1] > a[1] ? b : a), ["", 0])[0];
  const role = (key) => Number(key[0]);

  // `all`: every feature of a director, the best known first. `whole`: whether that's really all of them.
  U.Facts = class {
    constructor(director, all, whole) {
      this.director = director;
      this.all = whole;
      this.people = new Map(); // Film -> set of "role id", without the director.
      this.together = new Map(); // "role id" -> in how many films.
      this.names = new Map();
      this.made = all.filter((f) => f.year).sort((a, b) => a.year - b.year || (a.date || "").localeCompare(b.date || ""));
      this.read = all.filter((f) => f.loaded);
      // Every feature is here and its page was read, so "the first" and "the only one" can be said.
      this.complete = whole && this.made.length === all.length && this.read.length === all.length;
      this.regular = all.length <= 6 ? 2 : 3;
      for (const f of this.read) for (const key of this.of(f)) add(this.together, key);
      this.facts = new Map(all.map((f) => [f, this.work(f).sort((a, b) => b.worth - a.worth)]));
    }

    of(f) {
      if (!f.loaded) return new Set();
      let keys = this.people.get(f);
      if (!keys) {
        this.people.set(f, keys = new Set());
        ROLES.forEach((r, n) => f[r].forEach(([id, name]) => {
          if (id === this.director) return;
          keys.add(n + id);
          if (!this.names.has(n + id)) this.names.set(n + id, name);
        }));
      }
      return keys;
    }
    writes(f) { return f.writers.some(([id]) => id === this.director); }

    // How much someone matters in this director's films, from 0 to 1.
    worth(key) {
      const n = this.together.get(key) || 0, r = role(key);
      return n < (r === CAMERA ? this.regular + 2 : this.regular) ? 0 : Math.min(1, 0.4 + 0.06 * n) - (r === COMPOSER ? 0.12 : r === CAMERA ? 0.22 : 0);
    }
    first(key, f) { return this.complete && !this.made.some((x) => x !== f && x.year <= f.year && this.of(x).has(key)); }
    with(key) {
      const name = this.names.get(key);
      return [`con ${name} en la escritura`, `con ${name} en el reparto`, `con música de ${name}`, `con fotografía de ${name}`][role(key)];
    }
    best(keys) { return [...keys].reduce((a, k) => (this.worth(k) > (a ? this.worth(a) : 0) ? k : a), null); }

    work(f) {
      const { made, complete, read } = this, some = [], n = made.length, at = made.indexOf(f);
      const say = (kind, text, worth, about = "") => some.push({ kind, text, worth, about });
      const sameYear = made[at - 1]?.year === f.year || at >= 0 && made[at + 1]?.year === f.year;

      // Its place in their career.
      if (this.all && n > 2 && at >= 0) {
        if (!sameYear && at === 0) say("debut", f.directors.length > 1 ? "Su primer largometraje, codirigido." : "Su primer largometraje.", 0.8);
        else if (!sameYear && f.directors.length === 1 && made.slice(0, at).every((x) => x.directors.length > 1)) say("debut", "Su primer largometraje en solitario.", 0.8);
        if (at === n - 1 && !sameYear) say("last", new Date().getFullYear() - f.year < 9 ? "Su largometraje más reciente." : "Su último largometraje.", 0.6);
        if (at > 0 && f.year - made[at - 1].year >= 6) say("gap", `Su vuelta al largometraje, ${f.year - made[at - 1].year} años después de «${made[at - 1].name}».`, 0.5);
        if (complete && n > 5 && f.minutes >= 150 && made.every((x) => x === f || x.minutes < f.minutes)) say("long", "Su película más larga.", 0.35);
      }

      // What they had never done, or did only once.
      if (complete && n > 5) for (const [g, she, one, many] of GENRES) {
        if (!f.genres.includes(g)) continue;
        const same = made.filter((x) => x.genres.includes(g)), before = same.some((x) => x !== f && x.year <= f.year);
        if (same.length === 1) {
          if (!LOOSE.includes(g)) say("genre", `Su ${she ? "única" : "único"} ${one}.`, 0.55, g);
        } else if (!before && same.length > 2 && at > 2 && g !== "Drama") say("genre", `${she ? "La primera" : "El primero"} de sus ${same.length} ${many}.`, 0.5, g);
      }
      if (f.saga) {
        const saga = made.filter((x) => x !== f && x.saga === f.saga), next = saga.filter((x) => x.year > f.year).map((x) => `«${x.name}»`);
        if (next.length && next.length === saga.length) say("saga", `Abre una saga que sigue con ${next.length < 3 ? next.join(" y ") : `${next[0]} y ${next.length - 1} más`}.`, 0.6);
      }
      if (!f.loaded) return some;

      // Who it's made with.
      const best = this.best([...this.of(f)].filter((k) => this.worth(k) && this.first(k, f)));
      if (best) say("people", `La primera de sus ${this.together.get(best)} películas ${this.with(best)}.`, this.worth(best), best);
      const won = (f.prizes || []).reduce((a, p) => (!a || p.worth > a.worth ? p : a), null);
      if (won) say("prize", won.text, won.worth);

      const author = f.authors.find(([id, name]) => id !== this.director && !f.writers.some((w) => w[1] === name))?.[1];
      const source = (f.sources || []).find((s) => s.toLowerCase() !== f.name.toLowerCase());
      if (author) say("from", `Adapta una obra de ${author}${author.endsWith(".") ? "" : "."}`, 0.45);
      else if (source) say("from", `Se basa en «${source}».`, 0.33);
      if (f.subjects?.length) say("about", `De fondo, ${two(f.subjects)}.`, 0.55);

      // Another language, another country.
      const spoken = new Map(), where = new Map(), written = read.filter((x) => this.writes(x)).length;
      for (const x of read) {
        add(spoken, x.language);
        x.countries.forEach((c) => add(where, c));
      }
      const home = top(where), tongue = top(spoken), name = (type, code) => {
        try {
          return new Intl.DisplayNames(["es"], { type }).of(code) || "";
        } catch {
          return "";
        }
      };
      if (complete && n > 3 && f.language && f.language !== tongue && !["xx", "zxx"].includes(f.language)) {
        const its = name("language", f.language), only = spoken.get(f.language) === 1;
        if (its.length > 3 && (only || at > 1) && made.every((x) => x === f || x.year > f.year || x.language && x.language !== f.language)) say("abroad", `La ${only ? "única" : "primera"} que hizo en ${its}.`, 0.6);
      }
      const from = f.countries[0];
      if (n > 3 && home && where.get(home) * 2 > read.length && from && !f.countries.includes(home)) {
        // Only when there's no doubt: a stage of their career somewhere else, or another language too.
        const place = name("region", from), its = name("region", home);
        if (place.length > 3 && read.filter((x) => x.countries.includes(from) && !x.countries.includes(home)).length >= 4) say("abroad", `De su etapa en ${place}.`, 0.5);
        else if (its.length > 3 && f.language && f.language !== tongue) say("abroad", `Hecha fuera de ${its}.`, 0.45);
      }
      if (read.length > 4 && written * 4 >= read.length * 3 && !this.writes(f) && f.writers.length) say("script", "De las pocas cuyo guion no firma.", 0.45);
      else if (complete && read.length > 4 && this.writes(f) && written * 3 <= read.length) say("script", "También firma el guion, algo poco habitual en su cine.", 0.45);
      const theme = THEMES.find(([word]) => f.themes.some((t) => (t.toLowerCase() + " ").includes(word)));
      if (theme) say("about", `Uno de sus temas: ${theme[1]}.`, 0.32);
      return some;
    }

    // From 0 to 1: how much it says about its director that the films in `chosen` haven't said yet.
    adds(f, chosen) {
      const good = this.facts.get(f).filter((x) => x.kind !== "long" && x.worth >= 0.35);
      const sum = (good[0]?.worth || 0) + (good[1]?.worth || 0) / 2;
      // Someone they always work with, not met yet, even if it isn't their first film together.
      const meets = Math.max(0, ...[...this.of(f)].filter((k) => role(k) <= ACTOR && !chosen.some((x) => this.of(x).has(k))).map((k) => this.worth(k)));
      return Math.min(1, sum / 1.5 * 0.7 + meets * 0.3);
    }

    // Writes why each film of a route is there: what it adds to those before it.
    explain(stops) {
      const used = new Map(), met = new Map(), said = new Set(); // `met`: people already mentioned, and in which film.
      let last = "";
      const pick = (all, other, least) => {
        let best = null, most = least;
        for (const x of all) {
          if (x.kind === other?.kind || said.has(x.text)) continue;
          const worth = x.worth - 0.06 * (used.get(x.kind) || 0) - (!other && x.kind === last ? 0.25 : 0);
          if (!best && !other || worth > most) [best, most] = [x, worth];
        }
        return best;
      };
      for (const s of stops) {
        const here = [...this.of(s.film)].filter((k) => this.worth(k));
        const known = this.best(here.filter((k) => met.has(k))), fresh = this.best(here.filter((k) => !met.has(k) && !this.first(k, s.film)));
        const all = this.facts.get(s.film).map((x) => (x.kind === "people" && met.has(x.about) // Who's already come up in a later one.
          ? { ...x, text: `Su primera película ${this.with(x.about)}, antes de «${met.get(x.about).name}».` } : x));
        if (known) {
          const name = this.names.get(known), like = `, como en «${met.get(known).name}».`;
          all.push({ kind: "people", worth: 0.55, about: known, text: [`Vuelve ${name} a la escritura`, `Vuelve ${name}`, `Otra vez con música de ${name}`, `Otra vez con fotografía de ${name}`][role(known)] + like });
        }
        if (fresh) {
          const n = this.together.get(fresh);
          all.push({ kind: "people", worth: this.worth(fresh) - 0.1, about: fresh, text: this.complete ? `Una de sus ${n} películas ${this.with(fresh)}.` : `${up(this.with(fresh))}, como al menos ${n - 1} más de sus películas.` });
        }
        const lead = pick(all, null, 0), more = lead && pick(all, lead, 0.3);
        s.why = lead ? [lead, more].filter(Boolean).map((x) => x.text).join(" ") : this.place(s.film);
        for (const x of [lead, more]) if (x) {
          add(used, x.kind);
          said.add(x.text);
          if (x.kind === "people") met.set(x.about, s.film);
        }
        last = lead?.kind || "";
      }
    }

    // When nothing else is known: between which films it was made.
    place(f) {
      if (!f.year) return "";
      const a = this.made.findLast((x) => x.year < f.year), b = this.made.find((x) => x.year > f.year);
      return a && b ? `La hizo entre «${a.name}» y «${b.name}».` : b ? `Anterior a «${b.name}».` : a ? `Posterior a «${a.name}».` : "";
    }

    regulars() { return [...this.together.keys()].filter((k) => this.worth(k)).sort((a, b) => this.worth(b) - this.worth(a) || a.localeCompare(b)); }

    // Those who write the most with this director.
    writers(most) { return this.regulars().filter((k) => role(k) === WRITER).slice(0, most).map((k) => k.slice(1)); }

    // Which of the regulars is in a film by someone else, as "con X en la escritura", or "". `of`: also in which of these.
    shared(other, of) {
      const best = this.best(this.of(other)), same = best && of?.find((f) => this.of(f).has(best));
      return best ? this.with(best) + (same ? `, como en «${same.name}»` : "") : "";
    }

    // Who this director is, in a couple of lines, or "".
    about() {
      const { made } = this, count = new Map(), a = made[0]?.year, b = made.at(-1)?.year;
      if (made.length < 3) return "";
      for (const f of made) f.genres.forEach((g) => add(count, g));
      const kinds = GENRES.filter(([g]) => count.get(g) > 1 && count.get(g) * 5 >= made.length * 2).sort((x, y) => count.get(y[0]) - count.get(x[0])).slice(0, 2).map((g) => g[3]);
      if (kinds[1] && kinds[0].startsWith("películas ")) kinds[1] = kinds[1].replace("películas ", "");
      const first = [a !== b && `De ${a} a ${b}`, kinds.length && "sobre todo " + two(kinds)].filter(Boolean).join(", ");
      const who = [], names = new Set();
      for (const k of this.regulars()) {
        const name = this.names.get(k);
        if (who.length < 3 && !names.has(name)) who.push(`${name} (${["guion", "reparto", "música", "fotografía"][role(k)]})`);
        names.add(name);
      }
      return [first && up(first) + ".", who.length && `A menudo con ${who.length > 1 ? `${who.slice(0, -1).join(", ")} y ${who.at(-1)}` : who[0]}.`].filter(Boolean).join(" ");
    }
  };
})();
