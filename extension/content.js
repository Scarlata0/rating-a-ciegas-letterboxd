// Blind Rating for Letterboxd: hides the average rating until you log the film or choose to see it.
(() => {
  "use strict";

  const api = typeof browser !== "undefined" ? browser : chrome;
  const root = document.documentElement;
  const t = (key, ...subs) => api.i18n.getMessage(key, subs);
  const slugMatch = location.pathname.match(/^\/film\/([^/]+)/);
  if (!slugMatch) return;
  const slug = slugMatch[1];

  const DEFAULT_SETTINGS = { hideReviewStars: true, rememberReveals: false, showFilmAffinity: true };
  let settings = { ...DEFAULT_SETTINGS };
  let watchedCache = {};
  let revealedCache = {};
  let ready = false;
  let revealedThisVisit = false;
  let watchedNow = false;
  let faCache = {};
  let faState = null; // null = not asked yet, then { status: "loading" | "ok" | "none" | "error", ... }

  function storageGet(keys) {
    return new Promise((resolve) => api.storage.local.get(keys, (v) => resolve(v || {})));
  }

  function storageSet(obj) {
    return new Promise((resolve) => api.storage.local.set(obj, () => resolve()));
  }

  // true = vista, false = no vista, null = no se puede saber (sin sesión o panel aún sin cargar)
  function readWatchedState() {
    const panel = document.getElementById("userpanel");
    if (!panel) return null;

    const watch = panel.querySelector(".action.-watch");
    if (watch) return watch.classList.contains("-on");

    const row = panel.querySelector(".actions-row1");
    if (row) {
      const first = (row.innerText || row.textContent || "").trim().toLowerCase().split(/\s*\n\s*/)[0];
      if (first === "watched" || first === "reviewed") return true;
      if (first === "watch") return false;
    }
    return null;
  }

  function applyClasses() {
    const unlocked = watchedNow || revealedThisVisit || (settings.rememberReveals && !!revealedCache[slug]);
    root.classList.toggle("lbxr-unlocked", unlocked);
    root.classList.toggle("lbxr-review-stars-ok", !settings.hideReviewStars);
    root.classList.toggle("lbxr-fa-off", !settings.showFilmAffinity);
    // Nothing is requested from FilmAffinity while the rating is still hidden.
    if (unlocked && settings.showFilmAffinity) ensureFilmAffinity();
  }

  /* ---------- FilmAffinity ---------- */

  const DAY = 864e5;
  const lang = api.i18n.getUILanguage().toLowerCase().startsWith("es") ? "es" : "en";
  const norm = (s) => s.normalize("NFD").replace(/[\u0300-\u036f]/g, "").toLowerCase().replace(/[^\p{L}\p{N}]+/gu, " ").trim();

  function ask(message) {
    return new Promise((resolve, reject) => {
      api.runtime.sendMessage({ lang, ...message }, (res) => {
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
  const filmId = (url) => (String(url).match(/\/film(\d+)\.html/) || [])[1];

  // Only accepts a search hit whose title is the same and whose year is at most one off.
  function pickSearchHit(page, film) {
    const direct = filmId(page.url);
    if (direct) return direct;
    const wanted = film.titles.map(norm);
    const hits = new Set();
    for (const a of parseHtml(page.html).querySelectorAll('a[href*="/film"]')) {
      const id = filmId(a.getAttribute("href"));
      const title = norm(a.getAttribute("title") || a.textContent);
      if (!id || !title || !wanted.includes(title)) continue;
      const card = a.closest(".se-it") || a.closest(".movie-card, li, tr") || a.parentElement;
      const years = card.textContent.match(/(?<!\d)(?:19|20)\d{2}(?!\d)/g) || [];
      if (film.year && years.some((y) => Math.abs(y - film.year) <= 1)) hits.add(id);
    }
    return hits.size === 1 ? [...hits][0] : null;
  }

  async function lookupFilmAffinity() {
    const film = pageFilm();
    let ids = await ask({ fa: "resolve", imdb: film.imdb, tmdb: film.tmdb, slug }).catch(() => []);
    if (!ids.length && film.titles.length) {
      const hit = pickSearchHit(await ask({ fa: "search", title: film.titles[0] }), film);
      if (hit) ids = [hit];
    }
    if (!ids.length) return { status: "none" };
    const page = await ask({ fa: "film", id: ids[0] });
    const data = LbxrFA.parseFilm(parseHtml(page.html), page.html);
    return { status: data.avg ? "ok" : "none", id: ids[0], ...data };
  }

  function ensureFilmAffinity() {
    const anchor = document.querySelector("section.ratings-histogram-chart");
    // The IMDb link sits below the header, so wait until the whole page has been parsed.
    if (!anchor || document.readyState === "loading") return;
    if (!faState) {
      const hit = faCache[slug];
      const ttl = hit && hit.status === "ok" && hit.histogram ? 7 * DAY : DAY;
      if (hit && Date.now() - hit.at < ttl) {
        faState = hit;
      } else {
        faState = { status: "loading" };
        lookupFilmAffinity()
          .then((result) => {
            faState = { ...result, at: Date.now() };
            return saveFilmAffinity(faState);
          })
          .catch(() => { faState = { status: "error" }; })
          .then(renderFilmAffinity);
      }
    }
    if (!document.querySelector(".lbxr-fa")) renderFilmAffinity();
  }

  async function saveFilmAffinity(entry) {
    const { fa } = await storageGet(["fa"]);
    const newest = Object.entries({ ...fa, [slug]: entry }).sort((a, b) => b[1].at - a[1].at).slice(0, 300);
    faCache = Object.fromEntries(newest);
    await storageSet({ fa: faCache });
  }

  function renderFilmAffinity() {
    const anchor = document.querySelector("section.ratings-histogram-chart");
    if (!anchor || !faState) return;
    const el = (tag, cls, text) => {
      const n = document.createElement(tag);
      n.className = cls;
      if (text) n.textContent = text;
      return n;
    };
    const s = faState;
    const box = el("section", "section lbxr-fa");
    const header = el("header", "lbxr-fa-header");
    const name = el("a", "lbxr-fa-name", "FilmAffinity");
    const base = "https://www.filmaffinity.com/" + (lang === "es" ? "es" : "us");
    name.href = s.id
      ? `${base}/film${s.id}.html`
      : `${base}/search.php?stype=title&stext=${encodeURIComponent(pageFilm().titles[0] || "")}`;
    name.target = "_blank";
    name.rel = "noopener noreferrer";
    header.append(name);
    if (s.status === "ok" && s.votes) header.append(el("span", "lbxr-fa-votes", t("faVotes", s.votes.toLocaleString(lang, { useGrouping: "always" }))));
    box.append(header);

    if (s.status !== "ok") {
      box.append(el("p", "lbxr-fa-note", t({ loading: "faLoading", none: "faNone", error: "faError" }[s.status])));
    } else {
      const body = el("div", "lbxr-fa-body");
      if (s.histogram) {
        const bars = el("div", "lbxr-fa-bars");
        bars.setAttribute("role", "img");
        bars.setAttribute("aria-label", t("faChart"));
        const total = s.histogram.reduce((a, b) => a + b, 0);
        s.histogram.forEach((h, i) => {
          const bar = el("i", "lbxr-fa-bar");
          bar.title = `${i + 1}/10 · ≈${Math.round((h / total) * 100)} %`;
          bar.style.setProperty("--h", h);
          bars.append(bar);
        });
        body.append(el("span", "lbxr-fa-star", "★"), bars);
      }
      const score = el("div", "lbxr-fa-score");
      // Out of 10 as on FilmAffinity; hovering (or tapping) the block turns it into Letterboxd's scale.
      const number = (n) => n.toLocaleString(lang, { minimumFractionDigits: 1, maximumFractionDigits: 2 });
      const avg = el("div", "lbxr-fa-avg");
      const outOf5 = el("span", "lbxr-fa-of5", number(s.avg / 2));
      outOf5.append(el("small", "", "/5"));
      avg.append(el("span", "lbxr-fa-of10", number(s.avg)), outOf5);
      score.append(avg, el("span", "lbxr-fa-star", "★★★★★"));
      body.append(score);
      box.append(body);
    }
    const old = document.querySelector(".lbxr-fa");
    if (old) old.replaceWith(box);
    else anchor.after(box);
  }

  function buildGate() {
    const gate = document.createElement("div");
    gate.className = "lbxr-gate";
    gate.dataset.step = "ask";
    gate.setAttribute("role", "region");
    gate.setAttribute("aria-label", t("gateLabel"));
    const el = (tag, cls, text) => {
      const n = document.createElement(tag);
      if (cls) n.className = cls;
      if (text) n.textContent = text;
      return n;
    };
    const btn = (cls, act, text) => {
      const b = el("button", cls, text);
      b.type = "button";
      b.dataset.act = act;
      return b;
    };
    const panel = (cls, title, text, buttons) => {
      const p = el("div", cls);
      const actions = el("div", "lbxr-actions");
      actions.append(...buttons);
      p.append(el("p", "lbxr-title", title), el("p", "lbxr-text", text), actions);
      return p;
    };
    gate.append(
      panel("lbxr-ask", t("gateTitle"), t("gateText"), [btn("lbxr-primary", "ask", t("gateShow"))]),
      panel("lbxr-confirm", t("confirmTitle"), t("confirmText"), [
        btn("lbxr-primary", "reveal", t("confirmYes")),
        btn("lbxr-secondary", "cancel", t("confirmNo")),
      ])
    );

    gate.addEventListener("click", (ev) => {
      const btn = ev.target.closest("button[data-act]");
      if (!btn) return;
      const act = btn.dataset.act;
      if (act === "ask") {
        gate.dataset.step = "confirm";
        gate.querySelector('[data-act="reveal"]').focus();
      } else if (act === "cancel") {
        gate.dataset.step = "ask";
        gate.querySelector('[data-act="ask"]').focus();
      } else if (act === "reveal") {
        revealedThisVisit = true;
        if (settings.rememberReveals) {
          revealedCache[slug] = Date.now();
          storageSet({ revealed: revealedCache });
        }
        applyClasses();
      }
    });
    return gate;
  }

  function ensureGate() {
    if (document.querySelector(".lbxr-gate")) return;
    const section = document.querySelector("section.ratings-histogram-chart");
    if (section) {
      const header = section.querySelector(".section-header");
      const gate = buildGate();
      if (header) header.after(gate);
      else section.prepend(gate);
    }
  }

  function update() {
    if (!ready) return;
    const state = readWatchedState();
    if (state === true) {
      watchedNow = true;
      if (!watchedCache[slug]) {
        watchedCache[slug] = Date.now();
        storageSet({ watched: watchedCache });
      }
    } else if (state === false) {
      watchedNow = false;
      if (watchedCache[slug]) {
        delete watchedCache[slug];
        storageSet({ watched: watchedCache });
      }
    } else {
      // Sin panel de usuario (subpáginas o sin sesión): usamos lo último que sabemos.
      watchedNow = !!watchedCache[slug];
    }
    ensureGate();
    applyClasses();
  }

  let scheduled = false;
  function scheduleUpdate() {
    if (scheduled) return;
    scheduled = true;
    requestAnimationFrame(() => {
      scheduled = false;
      update();
    });
  }

  new MutationObserver(scheduleUpdate).observe(root, {
    childList: true,
    subtree: true,
    attributes: true,
    attributeFilter: ["class"],
  });

  api.storage.onChanged.addListener((changes, area) => {
    if (area !== "local") return;
    if (changes.settings) settings = { ...DEFAULT_SETTINGS, ...(changes.settings.newValue || {}) };
    if (changes.watched) watchedCache = changes.watched.newValue || {};
    if (changes.revealed) {
      revealedCache = changes.revealed.newValue || {};
      // El botón "Volver a ocultar" del menú vacía la lista: también tapa lo desvelado en esta visita.
      if (!revealedCache[slug]) revealedThisVisit = false;
    }
    scheduleUpdate();
  });

  storageGet(["settings", "watched", "revealed", "fa"]).then((data) => {
    settings = { ...DEFAULT_SETTINGS, ...(data.settings || {}) };
    watchedCache = data.watched || {};
    revealedCache = data.revealed || {};
    faCache = data.fa || {};
    ready = true;
    update();
  });
})();
