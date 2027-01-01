// What the tools share: reading Letterboxd as the signed-in member sees it, and the pieces they're made of.
// It only reads: nothing here changes anything in the account.
"use strict";
var browser = globalThis.browser || globalThis.chrome;
var U = globalThis.LbxU || (globalThis.LbxU = {});

(() => {
  if (U.h) return;
  const MIN = 60e3, DAY = 864e5;
  U.DAY = DAY;
  U.ask = async (ask, more) => {
    const got = await browser.runtime.sendMessage({ ask, ...more });
    if (!got?.ok) throw new Error(got?.error || "no answer");
    return got.data;
  };
  U.store = {
    get: async (key) => (await browser.storage.local.get(key))[key],
    set: (key, value) => browser.storage.local.set({ [key]: value }),
  };
  U.sleep = (ms) => new Promise((ok) => setTimeout(ok, ms));
  U.shuffle = (list) => {
    const a = [...list];
    for (let i = a.length - 1; i > 0; i--) {
      const j = Math.floor(Math.random() * (i + 1));
      [a[i], a[j]] = [a[j], a[i]];
    }
    return a;
  };
  U.plain = (s) => s.normalize("NFD").replace(/\p{Mn}/gu, "").toLowerCase().replace(/[^\p{L}\p{N}]+/gu, " ").trim();
  U.time = (m) => (m < 60 ? `${m} min` : `${Math.floor(m / 60)} h${m % 60 ? ` ${m % 60} min` : ""}`);

  // ---- Requests ----

  class Refused extends Error {
    constructor(code) {
      super("HTTP " + code);
      this.code = code;
    }
  }
  U.Refused = Refused;

  const AT_ONCE = 5;
  const queue = [];
  let busy = 0;
  function next() {
    while (busy < AT_ONCE && queue.length) {
      const { job, ok, no } = queue.shift();
      busy++;
      job().then(ok, no).finally(() => {
        busy--;
        next();
      });
    }
  }
  const queued = (job, soon) => new Promise((ok, no) => {
    queue[soon ? "unshift" : "push"]({ job, ok, no });
    next();
  });

  // A page of letterboxd.com. `soon`: before what's waiting already.
  U.page = (path, soon) => queued(async () => {
    for (let turn = 0; ; turn++) {
      let res = null;
      try {
        res = await fetch(new URL(path, "https://letterboxd.com"), { credentials: "include", signal: AbortSignal.timeout(30000) });
      } catch (e) {
        if (turn >= 1) throw e;
      }
      if (res?.ok) return { url: res.url, doc: new DOMParser().parseFromString(await res.text(), "text/html") };
      if (res?.headers.get("cf-mitigated")) throw new Refused("robot");
      if (res && res.status !== 429 && res.status < 500 || turn >= 2) throw new Refused(res ? String(res.status) : "net");
      await U.sleep(1500 * (turn + 1));
    }
  }, soon);

  U.trouble = (e) => (e?.code === "robot" || e?.code === "429"
    ? "Letterboxd pide una pausa. Recarga la página y prueba otra vez en un minuto."
    : "No se ha podido leer Letterboxd. Mira la conexión y prueba otra vez.");

  // Does `job` with each of `list`, and says how many are done. What fails is left out.
  U.each = async (list, job, progress) => {
    let done = 0;
    const all = await Promise.all(list.map((x) => job(x).catch((e) => {
      if (e?.code === "robot") throw e;
      return null;
    }).finally(() => progress?.(++done, list.length))));
    return all.filter((x) => x != null);
  };

  // ---- Films ----

  const films = new Map(); // One object for each film, by its name in the address.
  U.film = (slug, name, year) => {
    let f = films.get(slug);
    if (!f) films.set(slug, f = { slug, name: name || slug, year: year || 0, minutes: 0, genres: [], directors: [], rating: 0, mine: 0, rank: 0.5 });
    else if (name && !f.loaded) {
      f.name = name;
      f.year = year || f.year;
    }
    return f;
  };
  U.url = (f) => `https://letterboxd.com/film/${f.slug}/`;
  U.by = (f) => f.directors.slice(0, 3).map((d) => d.name).join(", ") + (f.directors.length > 3 ? " y más" : "");

  // The posters of a page, in order.
  U.grid = (doc) => {
    const had = new Set(), all = [];
    for (const n of doc.querySelectorAll("[data-item-slug]")) {
      const slug = n.dataset.itemSlug;
      if (!slug || had.has(slug) || n.closest("#poster-modal") || /"isAdultThemed":true/.test(n.dataset.resolvablePosterPath || "")) continue;
      had.add(slug);
      const [, name, year] = (n.dataset.itemName || "").match(/^(.*?)(?: \((\d{4})\))?$/) || [];
      const f = U.film(slug, name, Number(year) || 0);
      const item = n.closest("li, article, tr");
      const stars = item?.querySelector('.rating[class*="rated-"]')?.className.match(/rated-(\d+)/);
      all.push({ film: f, mine: stars ? stars[1] / 2 : 0, liked: !!item?.querySelector(".like, .icon-liked, .liked-micro") });
    }
    return all;
  };

  // Every page of a list of posters.
  U.list = async (path, most = 200, progress) => {
    const first = await U.page(path, true);
    const last = Math.max(1, ...[...first.doc.querySelectorAll(".paginate-page a, .paginate-pages a")].map((a) => Number(a.getAttribute("href")?.match(/\/page\/(\d+)/)?.[1]) || 1));
    const all = [U.grid(first.doc)], n = Math.min(last, most);
    progress?.(all[0].length, n > 1 ? all[0].length * n : 0);
    let count = all[0].length;
    await Promise.all(Array.from({ length: n - 1 }, async (_, i) => {
      all[i + 1] = U.grid((await U.page(`${path}page/${i + 2}/`)).doc);
      progress?.(count += all[i + 1].length, all[0].length * n);
    }));
    const had = new Set();
    const items = all.flat().filter((x) => !had.has(x.film.slug) && had.add(x.film.slug));
    items.whole = last <= most;
    items.doc = first.doc;
    return items;
  };

  const COUNTRY = new Map();
  function countryCode(name) {
    if (!COUNTRY.size) {
      const names = new Intl.DisplayNames(["en"], { type: "region" });
      for (let a = 65; a < 91; a++) for (let b = 65; b < 91; b++) {
        const code = String.fromCharCode(a, b), said = names.of(code);
        if (said !== code && !COUNTRY.has(said)) COUNTRY.set(said, code);
      }
      for (const [n, c] of [["USA", "US"], ["UK", "GB"], ["Czechia", "CZ"], ["Hong Kong", "HK"], ["Russian Federation", "RU"], ["Turkey", "TR"], ["Bosnia and Herzegovina", "BA"]]) COUNTRY.set(n, c);
    }
    return COUNTRY.get(name) || "";
  }

  // The page lists the original language first; its hidden data mixes it with every other one that's heard.
  const LANGUAGE = new Map();
  function languageCode(doc, all) {
    if (!LANGUAGE.size) {
      const names = new Intl.DisplayNames(["en"], { type: "language", fallback: "none" });
      for (let a = 97; a < 123; a++) for (let b = 97; b < 123; b++) {
        const code = String.fromCharCode(a, b), said = names.of(code);
        if (said && !LANGUAGE.has(said)) LANGUAGE.set(said, code);
      }
      for (const [n, c] of [["Mandarin", "zh"], ["Cantonese", "yue"], ["Persian (Farsi)", "fa"], ["Greek (modern)", "el"], ["Norwegian Bokmål", "no"], ["Hebrew (modern)", "he"], ["No spoken language", "zxx"]]) LANGUAGE.set(n, c);
    }
    const name = doc.querySelector('a[href*="/films/language/"]')?.textContent.trim();
    return LANGUAGE.get(name) || (all.length === 1 ? all[0] : "");
  }

  const last = (href) => href.replace(/\/$/, "").split("/").pop();
  const ROLES = { writer: "writers", story: "writers", composer: "composers", cinematography: "camera", "original-writer": "authors" };

  // Everything a film's own page says that the tools use.
  U.details = (doc) => {
    let data = {};
    for (const s of doc.querySelectorAll('script[type="application/ld+json"]')) {
      try {
        const d = JSON.parse(s.textContent.replace(/\/\*.*?\*\//g, "").trim());
        if (d["@type"] === "Movie" || d["@type"] === "TVSeries" || d.duration) data = d;
      } catch {
        // The rest of the page says most of it too.
      }
    }
    const slug = last(data.url || doc.querySelector('meta[property="og:url"]')?.content || "");
    const person = (a) => [last(a.getAttribute("href")), a.textContent.trim()];
    const time = (data.duration || "").match(/PT(?:(\d+)H)?(?:(\d+)M)?/) || [];
    const d = {
      slug,
      name: data.name || doc.querySelector(".primaryname")?.textContent.trim() || slug,
      year: Number(doc.querySelector('.releasedate a, a[href^="/films/year/"]')?.textContent) || Number((data.dateCreated || "").slice(0, 4)) || 0,
      date: data.dateCreated || "",
      minutes: (Number(time[1]) || 0) * 60 + (Number(time[2]) || 0) || Number(doc.querySelector(".text-footer")?.textContent.match(/(\d+)\s*min/)?.[1]) || 0,
      genres: [].concat(data.genre || [...doc.querySelectorAll('a[href^="/films/genre/"]')].map((a) => a.textContent.trim())),
      directors: [].concat(data.director || []).map((x) => ({ slug: last(x.sameAs || ""), name: x.name })),
      rating: Number(data.aggregateRating?.ratingValue) || 0,
      image: /film-poster|\/upload\//.test(data.image || "") ? data.image : "",
      language: languageCode(doc, [].concat(data.inLanguage || [])),
      countries: [].concat(data.countryOfOrigin || []).map((x) => countryCode(x.name)).filter(Boolean),
      original: doc.querySelector(".originalname")?.textContent.trim() || "",
      tmdb: doc.body.dataset.tmdbId || "",
      tv: doc.body.dataset.tmdbType === "tv" || !!doc.querySelector('a[href*="themoviedb.org/tv/"]'),
      imdb: doc.querySelector('a[href*="imdb.com/title/tt"]')?.href.match(/tt\d+/)?.[0] || "",
      saga: [...doc.querySelectorAll('a[href*="/films/in/"]')].map((a) => a.getAttribute("href").match(/\/films\/in\/([^/]+)/)?.[1])[0] || "",
      actors: [...doc.querySelectorAll('.cast-list a[href^="/actor/"]')].slice(0, 7).map(person),
      writers: [], composers: [], camera: [], authors: [],
      themes: [...doc.querySelectorAll('a[href^="/films/theme/"], a[href^="/films/mini-theme/"]')].map((a) => a.textContent.trim()),
      similar: [...doc.querySelectorAll(".related-films")].filter((s) => s.querySelector('a[href*="/similar/"]')).flatMap((s) => U.grid(s).map((x) => [x.film.slug, x.film.name, x.film.year])),
    };
    for (const a of doc.querySelectorAll("#tab-panel-crew a, .cast-crew-details-tabs a")) {
      const role = ROLES[a.getAttribute("href")?.split("/")[1]];
      if (role && !d[role].some(([id]) => id === last(a.getAttribute("href")))) d[role].push(person(a));
    }
    return d;
  };

  function learn(d) {
    const f = U.film(d.slug, d.name, d.year);
    Object.assign(f, d, { loaded: true });
    if (d.language === "es") { // Spanish films go by their own title, not the English one.
      const at = U.atlas?.find(f.slug, d.name, d.year);
      f.name = at >= 0 ? U.atlas.title[at] : d.original || d.name;
    }
    return f;
  }

  // A film with all its page says. Kept in the browser, so each page is read once.
  const coming = new Map();
  U.full = (slug, soon) => {
    const f = films.get(slug);
    if (f?.loaded) return Promise.resolve(f);
    if (!coming.has(slug)) coming.set(slug, (async () => {
      const key = "film:" + slug, kept = await U.store.get(key);
      const old = kept && kept.d.year && kept.d.year < new Date().getFullYear() - 1 ? 90 : 4;
      if (kept && Date.now() - kept.at < old * DAY) return learn(kept.d);
      const d = U.details((await U.page(`/film/${slug}/`, soon)).doc);
      d.slug = slug;
      U.store.set(key, { at: Date.now(), d });
      return learn(d);
    })().finally(() => coming.delete(slug)));
    return coming.get(slug);
  };

  // What Letterboxd finds similar to a film, the most alike first.
  const near = new Map();
  U.similar = (slug) => {
    if (!near.has(slug)) {
      const job = U.page(`/film/${slug}/similar/`).then(({ doc }) => U.grid(doc).map((x) => x.film), () => []).then(async (got) => {
        got = got.filter((f) => f.slug !== slug);
        return got.length ? got : (await U.full(slug)).similar.map((s) => U.film(...s)); // The few on its own page.
      });
      near.set(slug, job);
      job.catch(() => near.delete(slug));
    }
    return near.get(slug);
  };

  // ---- Members ----

  // Who's signed in, or null. The site's own page says it.
  let me;
  U.me = () => {
    if (me !== undefined) return me;
    const script = [...document.scripts].find((s) => !s.src && /\bperson\s*=\s*\{/.test(s.textContent))?.textContent || "";
    const user = script.match(/\busername:\s*["']([\w-]+)["']/)?.[1];
    const signed = user && /\bloggedIn:\s*true/.test(script) ? user : document.cookie.match(/letterboxd\.signed\.in\.as=([\w-]+)/)?.[1];
    me = signed ? { user: signed, name: signed } : null;
    return me;
  };

  // The names of members in a page: links to a profile that have some text.
  function members(doc) {
    const all = new Map();
    for (const a of doc.querySelectorAll("#content a[href], .results a[href], .person-table a[href], body > a[href], a.name[href]")) {
      const user = a.getAttribute("href").match(/^\/([A-Za-z0-9_]{2,15})\/$/)?.[1], name = [...a.childNodes].filter((n) => !n.classList?.contains("badge")).map((n) => n.textContent).join("").trim();
      if (user && name && (a.matches(".name") || a.closest("h3, h2, .title-3, .person-summary")) && !all.has(user)) all.set(user, { user, name });
    }
    return [...all.values()];
  }
  U.following = async (user) => members((await U.page(`/${user}/following/`, true)).doc);

  // Search results. The site asks for them apart, so both addresses are tried.
  async function search(kind, text, read) {
    let wrong = null;
    for (const path of ["/s/search/", "/search/"]) {
      try {
        const got = read((await U.page(`${path}${kind}/${encodeURIComponent(text.replace(/[/\\]/g, " "))}/`, true)).doc);
        if (got.length) return got;
        wrong = null;
      } catch (e) {
        wrong = e;
      }
    }
    if (wrong) throw wrong;
    return [];
  }
  U.searchMembers = (text) => search("members", text, members);
  U.searchFilms = (text) => search("films", text, (doc) => U.grid(doc).map((x) => x.film));
  U.searchPeople = (text) => search("cast-crew", text, (doc) => {
    const all = new Map();
    for (const a of doc.querySelectorAll("a[href]")) {
      const [, role, slug] = a.getAttribute("href").match(/^\/(director|actor|writer|producer|composer|cinematography|editor)\/([\w-]+)\/$/) || [];
      const name = a.textContent.trim();
      if (!slug || !name || a.closest(".film-metadata, .contributorlist")) continue;
      const p = all.get(slug) || { slug, name, directs: false };
      p.directs ||= role === "director";
      all.set(slug, p);
    }
    return [...all.values()].sort((a, b) => b.directs - a.directs);
  });

  // What the member has seen, with their rating and likes. Kept, and read again once a day.
  let seen = null;
  U.seen = (fresh) => {
    if (!U.me()) return Promise.resolve(new Map());
    if (!seen || fresh) seen = (async () => {
      const key = "seen:" + U.me().user, kept = await U.store.get(key);
      let rows = kept?.rows;
      if (!rows || fresh || Date.now() - kept.at > DAY) {
        try {
          rows = (await U.list(`/${U.me().user}/films/`, 150)).map((x) => [x.film.slug, x.film.name, x.film.year, x.mine, x.liked]);
          await U.store.set(key, { at: Date.now(), rows });
        } catch (e) {
          if (!rows) throw e;
        }
      }
      const all = new Map();
      for (const [slug, name, year, mine, liked] of rows) {
        const f = U.film(slug, name, year);
        f.watched = true;
        f.mine = mine;
        f.liked = liked;
        all.set(slug, f);
      }
      return all;
    })();
    seen.catch(() => { seen = null; });
    return seen;
  };

  // The best rated and liked ones, best first.
  U.loved = async () => {
    const score = (f) => (f.mine >= 3.5 ? f.mine - 3 : 0) + (f.liked ? 1 : 0);
    return [...(await U.seen()).values()].filter((f) => score(f) > 0 && !(f.mine && f.mine < 3)).sort((a, b) => score(b) - score(a));
  };

  // Films opened from here may be marked as seen on their page. Asks about those when coming back.
  const opened = new Set();
  U.opened = (f) => opened.add(f.slug);
  document.addEventListener("visibilitychange", async () => {
    if (document.visibilityState !== "visible" || !opened.size || !U.me()) return;
    let changed = false;
    await Promise.all([...opened].map(async (slug) => {
      try {
        const { doc } = await U.page(`/csi/film/${slug}/sidebar-user-actions/?esiAllowUser=true`, true);
        const t = doc.querySelector(".-watch [data-is-watched], [data-is-watched]");
        if (!t) return;
        const now = t.dataset.isWatched === "true" || Number(t.dataset.logEntryCount) > 0, f = U.film(slug);
        if (now === !!f.watched) return;
        f.watched = now;
        const all = await U.seen();
        if (now) all.set(slug, f);
        else all.delete(slug);
        changed = true;
      } catch {
        // It'll be seen tomorrow, with the rest.
      }
    }));
    if (!changed) return;
    const rows = [...(await U.seen()).values()].map((f) => [f.slug, f.name, f.year, f.mine, !!f.liked]);
    const key = "seen:" + U.me().user;
    await U.store.set(key, { at: (await U.store.get(key))?.at || Date.now(), rows });
    dispatchEvent(new CustomEvent("lbxu-seen"));
  });

  // ---- Pieces ----

  U.h = (tag, props, ...children) => {
    const n = document.createElement(tag);
    for (const [k, v] of Object.entries(props || {})) {
      if (k.startsWith("on") && typeof v === "function") n.addEventListener(k.slice(2), v);
      else if (v === true) n.setAttribute(k, "");
      else if (v != null && v !== false) n.setAttribute(k, v);
    }
    n.append(...children.flat().filter((c) => c != null && c !== false && c !== ""));
    return n;
  };
  const h = U.h;
  U.chip = (label, on, action, more) => h("button", { type: "button", class: "chip" + (on ? " on" : "") + (more ? " " + more : ""), "aria-pressed": on == null ? null : String(!!on), onclick: action }, label);
  U.button = (label, action, more = "") => h("button", { type: "button", class: "button " + more, onclick: action }, label);
  U.note = (text) => h("p", { class: "note", role: "status" }, text);
  U.section = (title) => h("h3", { class: "section" }, title);

  U.dialog = (title, ...body) => {
    const d = h("dialog", { "aria-label": title }, h("div", { class: "bar" }, h("h2", {}, title), h("button", { type: "button", class: "x", "aria-label": "Cerrar", onclick: () => d.close() }, "×")), ...body);
    d.addEventListener("close", () => d.remove());
    d.addEventListener("click", (e) => { if (e.target === d) d.close(); });
    U.root.append(d);
    d.showModal();
    return d;
  };

  // ---- Posters ----

  let chosen = {};
  U.ready = U.store.get("posters").then((p) => { chosen = p || {}; });
  browser.storage.onChanged.addListener((c) => { if (c.posters) chosen = c.posters.newValue || {}; });

  const sized = (url, w) => url.replace(/-0-\d+-0-\d+-crop/, `-0-${w}-0-${w * 1.5}-crop`);

  // The small address of a film's poster, as the site's own pages ask for it. `still`: whether it's wanted when its turn comes.
  const covers = new Map(), wanted = []; // Film's name in the address -> { url, adult }, or a promise of it.
  let asking = 0;
  function nextCover() {
    while (asking < 6 && wanted.length) {
      const { slug, still, ok } = wanted.shift();
      if (still && !still()) {
        covers.delete(slug);
        ok(null);
        continue;
      }
      asking++;
      fetch(`https://letterboxd.com/film/${slug}/poster/std/230/`, { credentials: "include", cache: "force-cache", signal: AbortSignal.timeout(20000) }).then(async (r) => {
        if (!r.ok && r.status !== 404) throw new Refused(String(r.status));
        const d = r.ok ? await r.json() : {};
        return { url: /^https:\/\/a\.ltrbxd\.com\//.test(d.url) ? d.url : "", adult: !!d.shouldObfuscate };
      }).then((got) => covers.set(slug, got), () => covers.delete(slug)).finally(() => { // What fails is asked again the next time.
        asking--;
        ok(covers.get(slug) || null);
        nextCover();
      });
    }
  }
  U.covers = covers;
  U.cover = (slug, still) => {
    if (!covers.has(slug)) covers.set(slug, new Promise((ok) => wanted.push({ slug, still, ok })));
    const got = Promise.resolve(covers.get(slug));
    nextCover();
    return got;
  };

  // Addresses to try for a film's poster, the best first.
  U.posterOf = async (f) => {
    if (chosen[f.slug]) return [`https://image.tmdb.org/t/p/w342/${chosen[f.slug]}`];
    if (f.image) return [sized(f.image, 230), f.image];
    const url = (await U.cover(f.slug))?.url;
    return url ? [url] : [];
  };

  // Shows the first of these pictures that loads.
  U.load = async (img, urls) => {
    for (const u of urls) {
      if (await new Promise((ok) => {
        img.onload = () => ok(true);
        img.onerror = () => ok(false);
        img.src = u;
      })) return true;
    }
    return false;
  };

  // Calls what's given when the element comes into view, once.
  const pending = new WeakMap();
  const eye = new IntersectionObserver((all) => {
    for (const e of all) if (e.isIntersecting) {
      eye.unobserve(e.target);
      pending.get(e.target)?.();
    }
  }, { rootMargin: "300px" });
  U.whenSeen = (n, job) => {
    pending.set(n, job);
    eye.observe(n);
    return n;
  };

  // A poster with the film's name under it until it's loaded. `link`: opens the film's page in another tab.
  U.poster = (f, { link = true, title = f.name, action } = {}) => {
    const img = h("img", { alt: "", decoding: "async" });
    const box = action ? h("button", { type: "button", class: "poster", "aria-label": title, onclick: action }, h("span", {}, title), img)
      : link ? h("a", { class: "poster", href: U.url(f), target: "_blank", "aria-label": title, onclick: () => U.opened(f) }, h("span", {}, title), img)
        : h("div", { class: "poster" }, h("span", {}, title), img);
    U.whenSeen(box, async () => {
      if (await U.load(img, await U.posterOf(f).catch(() => []))) img.classList.add("here");
    });
    return box;
  };
  U.link = (f, label = "Ver la ficha ›") => h("a", { class: "go", href: U.url(f), target: "_blank", onclick: () => U.opened(f) }, label);
})();
