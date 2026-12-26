// Blind Rating for Letterboxd: hides the average rating until you log the film or choose to see it.
(() => {
  "use strict";

  const api = typeof browser !== "undefined" ? browser : chrome;
  const root = document.documentElement;
  const t = (key) => api.i18n.getMessage(key);
  const slugMatch = location.pathname.match(/^\/film\/([^/]+)/);
  if (!slugMatch) return;
  const slug = slugMatch[1];

  const DEFAULT_SETTINGS = { hideReviewStars: true, rememberReveals: false, sources: ["filmaffinity"] };
  let settings = { ...DEFAULT_SETTINGS };
  let watchedCache = {};
  let revealedCache = {};
  let ready = false;
  let revealedThisVisit = false;
  let watchedNow = false;

  function storageGet(keys) {
    return new Promise((resolve) => api.storage.local.get(keys, (v) => resolve(v || {})));
  }

  function storageSet(obj) {
    return new Promise((resolve) => api.storage.local.set(obj, () => resolve()));
  }

  // What the panel's first button says: "Watch" until the film is watched, logged or reviewed.
  function panelLabel() {
    const row = document.querySelector("#userpanel .actions-row1");
    const label = row && (row.querySelector('.-watch [class*="_label"]') || row);
    return (label && label.textContent.trim().toLowerCase().split(/\s+/)[0]) || null;
  }

  // The button is drawn late, but its data arrives in the panel's HTML.
  function watchedData(node) {
    const target = node.querySelector(".-watch [data-is-watched]");
    if (!target) return null;
    const { isWatched, logEntryCount, reviewCount } = target.dataset;
    return isWatched === "true" || Number(logEntryCount) > 0 || Number(reviewCount) > 0;
  }

  let asked = null; // { watched, label }: Letterboxd's own answer, and what the button said at the time.

  // true = watched, false = not watched, null = can't tell (signed out, or the panel hasn't loaded)
  function readWatchedState() {
    if (document.querySelector("#my-reviews .production-viewing")) return true;
    const label = panelLabel();
    // The button can lag behind after logging from the dialog, so the answer counts until the button changes.
    if (asked && (label === null || label === asked.label)) return asked.watched;
    if (["watched", "logged", "reviewed", "rewatched"].includes(label)) return true;
    if (label === "watch") return false;
    const panel = document.getElementById("userpanel");
    return panel && watchedData(panel);
  }

  // Asks Letterboxd for the user's panel without waiting for the page to do it.
  async function askWatched() {
    if (!/^\/film\/[^/]+\/?$/.test(location.pathname)) return;
    try {
      const res = await fetch(`/csi/film/${slug}/sidebar-user-actions/?esiAllowUser=true`, { credentials: "include", cache: "no-store" });
      if (!res.ok) return;
      const watched = watchedData(new DOMParser().parseFromString(await res.text(), "text/html"));
      if (watched === null) return;
      asked = { watched, label: panelLabel() };
      update();
    } catch {
      // The page's own panel will tell.
    }
  }

  // Marking, rating or logging the film happens in the panel or in a dialog. Asks again shortly after.
  let recheck = [];
  function askSoon(ev) {
    if (watchedNow) return;
    if (ev.type === "click" && !(ev.target instanceof Element && ev.target.closest('#userpanel, dialog, [role="dialog"], [class*="modal"]'))) return;
    recheck.forEach(clearTimeout);
    recheck = [700, 2500].map((ms) => setTimeout(() => { if (!watchedNow) askWatched(); }, ms));
  }
  document.addEventListener("click", askSoon, true);
  document.addEventListener("submit", askSoon, true);

  function applyClasses() {
    const unlocked = watchedNow || revealedThisVisit || (settings.rememberReveals && !!revealedCache[slug]);
    root.classList.toggle("lbxr-unlocked", unlocked);
    root.classList.toggle("lbxr-review-stars-ok", !settings.hideReviewStars);
    // Nothing is shown or requested from other sites while the rating is still hidden.
    LbxrSources.update(unlocked ? settings.sources : []);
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
    characterData: true, // The button's text changes in place when the film is marked.
    attributes: true,
    attributeFilter: ["class", "data-is-watched"],
  });

  // The other sites' blocks wait for the whole page, and nothing else may change after it loads.
  document.addEventListener("DOMContentLoaded", scheduleUpdate);

  api.storage.onChanged.addListener((changes, area) => {
    if (area !== "local") return;
    if (changes.settings) {
      settings = { ...DEFAULT_SETTINGS, ...(changes.settings.newValue || {}) };
      LbxrSources.retry();
    }
    if (changes.watched) watchedCache = changes.watched.newValue || {};
    if (changes.revealed) {
      revealedCache = changes.revealed.newValue || {};
      // El botón "Volver a ocultar" del menú vacía la lista: también tapa lo desvelado en esta visita.
      if (!revealedCache[slug]) revealedThisVisit = false;
    }
    scheduleUpdate();
  });

  storageGet(["settings", "watched", "revealed"]).then((data) => {
    settings = { ...DEFAULT_SETTINGS, ...(data.settings || {}) };
    watchedCache = data.watched || {};
    revealedCache = data.revealed || {};
    ready = true;
    update();
    if (!watchedNow) askWatched();
  });
})();
