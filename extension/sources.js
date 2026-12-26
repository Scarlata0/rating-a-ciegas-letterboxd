// The blocks with the ratings from other sites, below Letterboxd's own chart.
// content.js calls update() and only passes sources to show once the rating is unlocked.
(() => {
  "use strict";

  const api = typeof browser !== "undefined" ? browser : chrome;
  const t = (key, ...subs) => api.i18n.getMessage(key, subs);
  const lang = api.i18n.getUILanguage().toLowerCase().startsWith("es") ? "es" : "en";
  const DAY = 864e5;
  const slug = (location.pathname.match(/^\/film\/([^/]+)/) || [])[1];

  const SOURCES = {
    filmaffinity: {
      name: "FilmAffinity",
      link: (id) => `https://www.filmaffinity.com/${lang === "es" ? "es" : "us"}/film${id}.html`,
      search: (q) => `https://www.filmaffinity.com/${lang === "es" ? "es" : "us"}/search.php?stype=title&stext=${q}`,
    },
    imdb: {
      name: "IMDb",
      link: (id) => `https://www.imdb.com/title/${id}/ratings/`,
      search: (q) => `https://www.imdb.com/find/?q=${q}`,
    },
    rottentomatoes: {
      name: "Rotten Tomatoes",
      link: (id) => `https://www.rottentomatoes.com/${id}`,
      search: (q) => `https://www.rottentomatoes.com/search?search=${q}`,
    },
    metacritic: {
      name: "Metacritic",
      link: (id) => `https://www.metacritic.com/${id}/`,
      search: (q) => `https://www.metacritic.com/search/${q}/`,
    },
  };

  const states = {}; // source -> { status: "loading" | "ok" | "none" | "error" | "permission", id?, data? }
  let idsPromise = null;
  let shown = [];

  /* ---------- Looking the film up ---------- */

  function ask(name, message = {}) {
    return new Promise((resolve, reject) => {
      api.runtime.sendMessage({ ...message, ask: name, lang }, (res) => {
        if (api.runtime.lastError || !res) reject(new Error("no response"));
        else if (res.ok) resolve(res.data);
        else reject(new Error(res.error));
      });
    });
  }

  function pageFilm() {
    const imdbLink = document.querySelector('a[href*="imdb.com/title/tt"]');
    const og = document.querySelector('meta[property="og:title"]');
    const m = og && og.content.match(/^(.*) \((\d{4})\)$/);
    const original = document.querySelector(".originalname");
    return {
      imdb: imdbLink ? imdbLink.href.match(/tt\d+/)[0] : "",
      tmdb: document.body.dataset.tmdbType === "movie" ? document.body.dataset.tmdbId : "",
      titles: [m && m[1], original && original.textContent.trim()].filter(Boolean),
      year: m ? Number(m[2]) : null,
    };
  }

  const parseHtml = (html) => new DOMParser().parseFromString(html, "text/html");
  const norm = (s) => s.normalize("NFD").replace(/[\u0300-\u036f]/g, "").toLowerCase().replace(/[^\p{L}\p{N}]+/gu, " ").trim();

  // For films Wikidata can't link. Only accepts a hit with the same title and a year at most one off.
  async function searchFilmAffinity(film) {
    if (!film.titles.length) return null;
    const page = await ask("searchFilmAffinity", { title: film.titles[0] });
    const filmId = (url) => (String(url).match(/\/film(\d+)\.html/) || [])[1];
    if (filmId(page.url)) return filmId(page.url);
    const wanted = film.titles.map(norm);
    const hits = new Set();
    for (const a of parseHtml(page.html).querySelectorAll('a[href*="/film"]')) {
      const id = filmId(a.getAttribute("href"));
      if (!id || !wanted.includes(norm(a.getAttribute("title") || a.textContent))) continue;
      const card = a.closest(".se-it") || a.closest(".movie-card, li, tr") || a.parentElement;
      const years = card.textContent.match(/(?<!\d)(?:19|20)\d{2}(?!\d)/g) || [];
      if (film.year && years.some((y) => Math.abs(y - film.year) <= 1)) hits.add(id);
    }
    return hits.size === 1 ? [...hits][0] : null;
  }

  async function lookup(source) {
    const film = pageFilm();
    let id = source === "imdb" ? film.imdb : "";
    if (!id) {
      idsPromise ??= ask("resolve", { imdb: film.imdb, tmdb: film.tmdb, slug });
      const ids = await idsPromise.catch((err) => {
        idsPromise = null;
        if (source === "filmaffinity") return {}; // Its own search can still find the film.
        throw err;
      });
      id = ids[source];
    }
    if (!id && source === "filmaffinity") id = await searchFilmAffinity(film);
    if (!id) return { status: "none" };

    let data;
    if (source === "imdb") {
      const r = await ask("imdb", { id });
      const top = r?.counts ? Math.max(...r.counts) : 0;
      data = r && { scores: [{ value: r.avg, max: 10 }], votes: r.votes, histogram: top ? r.counts.map((n) => n / top) : null };
    } else {
      const { html } = await ask("film", { source, id });
      data = LbxrParsers[source](parseHtml(html), html);
    }
    return data ? { status: "ok", id, data } : { status: "none", id };
  }

  const storage = (method, arg) => new Promise((resolve) => api.storage.local[method](arg, resolve));
  let saving = Promise.resolve();

  function save(source, state) {
    // One at a time, so that two sources finishing together don't overwrite each other.
    saving = saving.then(async () => {
      const { ratings = {} } = await storage("get", ["ratings"]);
      ratings[slug] = { ...ratings[slug], [source]: state, at: Date.now() };
      const newest = Object.entries(ratings).sort((a, b) => b[1].at - a[1].at).slice(0, 300);
      await storage("set", { ratings: Object.fromEntries(newest) });
    }).catch(() => {});
  }

  async function load(source) {
    states[source] = { status: "loading" };
    try {
      const { ratings = {} } = await storage("get", ["ratings"]);
      const hit = ratings[slug] && ratings[slug][source];
      // An IMDb rating without its chart came from the fallback file, so it's asked for again.
      const noChart = source === "imdb" && hit?.status === "ok" && !hit.data.histogram;
      if (hit && !noChart && Date.now() - hit.at < (hit.status === "ok" ? 7 : 1) * DAY) {
        states[source] = hit;
      } else {
        render();
        states[source] = { ...(await lookup(source)), at: Date.now() };
        save(source, states[source]);
      }
    } catch (err) {
      states[source] = { status: err.message === "permission" ? "permission" : "error" };
    }
    render();
  }

  /* ---------- Drawing ---------- */

  function el(tag, cls, ...children) {
    const n = document.createElement(tag);
    if (cls) n.className = cls;
    n.append(...children.filter((c) => c !== null && c !== undefined));
    return n;
  }

  // In the site's own scale; hovering (or tapping) the block turns it into Letterboxd's.
  function scoreText({ value, max, percent }) {
    const format = (n, min) => n.toLocaleString(lang, { minimumFractionDigits: min, maximumFractionDigits: 2 });
    return el("span", "lbxr-ext-value",
      el("span", "lbxr-ext-own", percent ? `${value}%` : format(value, max === 10 ? 1 : 0)),
      el("span", "lbxr-ext-of5", format((value / max) * 5, 1), el("small", "", "/5"))
    );
  }

  const votes = (n) => el("span", "lbxr-ext-votes", t("extVotes", n.toLocaleString(lang, { useGrouping: "always" })));
  const stars = (n) => el("span", `lbxr-ext-stars lbxr-ext-stars-${n}`, ...Array.from({ length: n }, () => el("i")));

  function track({ value, max }) {
    const bar = el("i", "lbxr-ext-track");
    bar.style.setProperty("--w", `${(value / max) * 100}%`);
    return bar;
  }

  function chart(histogram, name) {
    const bars = el("div", "lbxr-ext-bars");
    bars.setAttribute("role", "img");
    bars.setAttribute("aria-label", t("extChart", name));
    const total = histogram.reduce((a, b) => a + b, 0);
    histogram.forEach((h, i) => {
      const bar = el("i", "lbxr-ext-bar");
      bar.title = `${i + 1}/10 · ≈${Math.round((h / total) * 100)} %`;
      bar.style.setProperty("--h", h);
      bars.append(bar);
    });
    return bars;
  }

  function block(source) {
    const { name, link, search } = SOURCES[source];
    const { status, id, data } = states[source];
    const badge = el("a", "lbxr-ext-name", name);
    badge.href = id ? link(id) : search(encodeURIComponent(pageFilm().titles[0] || ""));
    badge.target = "_blank";
    badge.rel = "noopener noreferrer";
    const box = el("section", `section lbxr-ext lbxr-box lbxr-ext-${source}`, badge);

    if (status !== "ok") {
      const key = { loading: "extLoading", none: "extNone", error: "extError", permission: "extPermission" }[status];
      box.append(el("p", "lbxr-ext-note", t(key, name)));
    } else if (data.scores[0].label) {
      box.append(el("div", "lbxr-ext-body lbxr-ext-rows", ...data.scores.flatMap((s) => [
        el("span", "lbxr-ext-label", s.label === "User score" ? t("extUserScore") : s.label), track(s), scoreText(s),
      ])));
    } else {
      box.append(el("div", "lbxr-ext-body",
        stars(1),
        data.histogram ? chart(data.histogram, name) : track(data.scores[0]),
        scoreText(data.scores[0]),
        data.votes ? votes(data.votes) : null,
        stars(5)));
    }
    return box;
  }

  // Gives Letterboxd's own chart the same box, label and vote count.
  function frameLetterboxd() {
    const box = document.querySelector("section.ratings-histogram-chart .rating-histogram");
    const layout = box && box.querySelector(".layout");
    if (!layout || box.querySelector(".lbxr-ext-name") || !document.documentElement.classList.contains("lbxr-unlocked")) return;
    box.classList.add("lbxr-box");
    box.prepend(el("span", "lbxr-ext-name", "Letterboxd"));
    // "Weighted average of 4.45 based on 362,947 ratings"
    const average = layout.querySelector(".averagerating");
    const tip = average ? average.dataset.originalTitle || average.title || "" : "";
    const count = tip.match(/([\d.,]+)\s+rating/);
    if (count) layout.append(votes(Number(count[1].replace(/\D/g, ""))));
    fit(box);
  }

  // The label sits over the lowest scores, whose bars are usually short. If one would reach it, the chart goes down.
  function fit(box) {
    const label = box.querySelector(".lbxr-ext-name").getBoundingClientRect();
    box.style.setProperty("--head", "0px");
    let head = 0;
    for (const bar of box.querySelectorAll(".lbxr-ext-bar, .barcolumn > .bar")) {
      const r = bar.getBoundingClientRect();
      if (r.left < label.right + 4) head = Math.max(head, label.bottom + 4 - r.top);
    }
    box.style.setProperty("--head", `${Math.ceil(head)}px`);
  }
  addEventListener("resize", () => document.querySelectorAll(".lbxr-box").forEach(fit));

  function render() {
    const anchor = document.querySelector("section.ratings-histogram-chart");
    if (!anchor) return;
    document.querySelector(".lbxr-ext-all")?.remove();
    if (!shown.length) return;
    const all = el("div", "lbxr-ext-all", ...shown.filter((s) => states[s]).map(block));
    anchor.after(all);
    all.querySelectorAll(".lbxr-box").forEach(fit);
  }

  // Called often (on every page change), so it does nothing unless there's something new.
  function update(sources) {
    frameLetterboxd();
    const wanted = Object.keys(SOURCES).filter((s) => sources.includes(s));
    // The IMDb link sits below the header, so wait until the whole page has been parsed.
    if (document.readyState === "loading" || !document.querySelector("section.ratings-histogram-chart")) return;
    const same = wanted.join() === shown.join();
    shown = wanted;
    const fresh = wanted.filter((s) => !states[s]);
    fresh.forEach(load);
    if (!same || (wanted.length && !document.querySelector(".lbxr-ext-all"))) render();
  }

  // After the options change, sites that failed get another try.
  function retry() {
    for (const s of Object.keys(states)) if (["error", "permission"].includes(states[s].status)) delete states[s];
  }

  globalThis.LbxrSources = { update, retry };
})();
