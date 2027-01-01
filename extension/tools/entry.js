// On every Letterboxd page: the chosen posters, their picker on film pages, and the way into the tools.
(() => {
  "use strict";
  if (window.top !== window) return;
  const TMDB = "https://image.tmdb.org/t/p/";
  const browser = globalThis.browser || globalThis.chrome;
  const t = (key, ...subs) => browser.i18n.getMessage(key, subs.map(String));
  const ask = async (ask, more) => {
    const got = await browser.runtime.sendMessage({ ask, ...more });
    if (!got?.ok) throw new Error(got?.error || "no answer");
    return got.data;
  };
  const h = (tag, props = {}, ...children) => {
    const n = document.createElement(tag);
    for (const [k, v] of Object.entries(props)) {
      if (k.startsWith("on")) n.addEventListener(k.slice(2), v);
      else if (v != null && v !== false) n.setAttribute(k, v === true ? "" : v);
    }
    n.append(...children.filter((c) => c != null && c !== false));
    return n;
  };

  // ---- Chosen posters: film's name in the address -> TMDB file ----

  let chosen = {};
  const sheet = h("style", { id: "lbxu-posters" });

  // The page draws its posters again and again, so it's told how with a rule instead of changing each picture.
  function paint() {
    sheet.textContent = Object.entries(chosen).filter(([s, f]) => /^[\w-]+$/.test(s) && /^[\w]+\.(jpg|png)$/.test(f)).map(([slug, file]) =>
      `[data-item-slug="${slug}"] .poster img, [data-item-slug="${slug}"] img.image { content: url("${TMDB}w342/${file}") !important; object-fit: cover; }\n`
      + `#js-poster-col [data-item-slug="${slug}"] img, #poster-modal [data-item-slug="${slug}"] img { content: url("${TMDB}w780/${file}") !important; }`).join("\n");
    if (!sheet.isConnected) (document.head || document.documentElement).append(sheet);
  }
  // Both can be turned off from the extension's icon. The tools are only in Spanish for now, so that's who has them at first.
  const on = { tools: false, posters: false };
  const told = (s) => {
    on.tools = s?.tools ?? /^es\b/.test(browser.i18n.getUILanguage());
    on.posters = s?.posters ?? true;
    if (on.posters) paint();
    else {
      sheet.remove();
      document.querySelector(".lbxu-pencil")?.remove();
    }
    if (!on.tools) document.querySelector(".lbxu-entry")?.remove();
    ready();
  };
  browser.storage.onChanged.addListener((c, area) => {
    if (area !== "local") return;
    if (c.posters) chosen = c.posters.newValue || {};
    if (c.settings) told(c.settings.newValue);
    else if (c.posters && on.posters) paint();
  });

  // File names of the posters in a TMDB "posters" page, and the other languages it has.
  function readPosters(html) {
    const from = html.indexOf('class="images posters');
    return [...new Set([...(from < 0 ? html : html.slice(from)).matchAll(/\/t\/p\/w\d+_and_h\d+_face\/([A-Za-z0-9]+\.(?:jpg|png))/g)].map((m) => m[1]))];
  }
  function readLanguages(html) {
    const all = [...new Set([...html.matchAll(/image_language=([A-Za-z-]+)"[^>]*id="image_language_/g)].map((m) => m[1]))].filter((l) => l !== "en");
    const first = [...all.filter((l) => l.startsWith("es")), ...all.filter((l) => l === "xx")];
    return [...first, ...all.filter((l) => !first.includes(l))];
  }

  const PICKER = `
    :host { all: initial; position: fixed; inset: 0; z-index: 2147483000; }
    * { box-sizing: border-box; }
    .back { position: absolute; inset: 0; background: #0b0e11d9; display: grid; place-items: center; padding: 24px; }
    .box { width: min(980px, 100%); height: 100%; max-height: 860px; display: flex; flex-direction: column; background: #14181c; border-radius: 8px; padding: 20px; color: #9ab; font: 14px/1.4 Graphik-Regular-Web, system-ui, sans-serif; }
    h2 { margin: 0; color: #fff; font-size: 20px; } p { margin: 6px 0 14px; }
    .grid { flex: 1; overflow: auto; display: grid; grid-template-columns: repeat(auto-fill, minmax(128px, 1fr)); gap: 10px; align-content: start; }
    .grid button { padding: 0; border: 2px solid transparent; border-radius: 5px; background: #2c3440; aspect-ratio: 2/3; overflow: hidden; cursor: pointer; }
    .grid button:hover, .grid button:focus-visible, .grid .on { border-color: #00e054; outline: 0; }
    img { width: 100%; height: 100%; object-fit: cover; display: block; }
    .row { display: flex; flex-wrap: wrap; gap: 8px; margin-top: 14px; }
    .row button { border: 0; border-radius: 4px; padding: 11px 16px; font: 600 14px system-ui, sans-serif; color: #fff; background: #456; cursor: pointer; }
    .row .main { background: #00ac1c; } [hidden] { display: none !important; }`;

  function picker(slug, type, id) {
    const host = h("div"), root = host.attachShadow({ mode: "closed" });
    const note = h("p", { role: "status" }, t("posterLooking")), grid = h("div", { class: "grid" });
    const files = new Set();
    let languages = [], closed = false;
    const close = () => {
      closed = true;
      host.remove();
      removeEventListener("keydown", key, true);
    };
    const key = (e) => {
      if (e.key !== "Escape") return;
      e.stopPropagation();
      close();
    };
    const pick = async (file) => {
      const all = { ...((await browser.storage.local.get("posters")).posters || {}) };
      if (file) all[slug] = file;
      else delete all[slug];
      await browser.storage.local.set({ posters: all });
      close();
    };
    const add = (html) => {
      for (const f of readPosters(html)) {
        if (files.has(f)) continue;
        files.add(f);
        grid.append(h("button", { type: "button", class: chosen[slug] === f ? "on" : null, "aria-label": t("posterNumber", files.size), onclick: () => pick(f) },
          h("img", { src: `${TMDB}w185/${f}`, loading: "lazy", alt: "" })));
      }
    };
    const load = async (count) => {
      more.hidden = true;
      for (const language of languages.splice(0, count)) {
        if (closed) return;
        note.textContent = t("posterMore");
        try {
          add(await ask("tmdb", { type, id, language }));
        } catch {
          // The other languages may still work.
        }
      }
      note.textContent = files.size ? t("posterCount", files.size) : t("posterNone");
      more.textContent = t("posterLanguages", languages.length);
      more.hidden = !languages.length;
    };
    const more = h("button", { type: "button", hidden: true, onclick: () => load(6) });
    const shut = h("button", { type: "button", onclick: close }, t("close"));
    root.append(h("style", {}, PICKER), h("div", { class: "back", onclick: (e) => { if (e.target === e.currentTarget) close(); } },
      h("div", { class: "box", role: "dialog", "aria-modal": "true", "aria-label": t("posterTitle") }, h("h2", {}, t("posterTitle")), note, grid,
        h("div", { class: "row" }, chosen[slug] && h("button", { type: "button", class: "main", onclick: () => pick(null) }, t("posterOriginal")), more, shut))));
    document.body.append(host);
    addEventListener("keydown", key, true);
    shut.focus();
    ask("tmdb", { type, id, language: "en" }).then((html) => {
      if (closed) return;
      add(html);
      languages = readLanguages(html);
      let now = languages.findIndex((l) => !l.startsWith("es") && l !== "xx"); // Those come on their own; the rest, on request.
      if (now < 0) now = languages.length;
      load(files.size ? now : Math.max(now, 6));
    }, (e) => { note.textContent = t(e.message === "permission" ? "posterPermission" : "posterError"); });
  }

  function pencil() {
    const slug = location.pathname.match(/^\/film\/([\w-]+)\/?$/)?.[1], link = document.querySelector('a[href*="themoviedb.org/"]')?.href.match(/\/(movie|tv)\/(\d+)/), { tmdbId = link?.[2], tmdbType } = document.body?.dataset || {};
    const column = document.getElementById("js-poster-col");
    if (!slug || !tmdbId || !column || column.querySelector(".lbxu-pencil")) return;
    const place = column.querySelector(".poster-list") || column;
    if (getComputedStyle(place).position === "static") place.style.position = "relative";
    place.append(h("button", {
      type: "button", class: "lbxu-pencil", title: t("posterChange"), "aria-label": t("posterChange"),
      style: "position:absolute;right:8px;top:8px;z-index:20;width:34px;height:34px;border:0;border-radius:50%;background:#14181ce0;color:#fff;font:17px/34px system-ui;cursor:pointer;padding:0",
      onclick: (e) => {
        e.preventDefault();
        e.stopPropagation();
        picker(slug, link?.[1] || (tmdbType === "tv" ? "tv" : "movie"), link?.[2] || tmdbId);
      },
    }, "✎"));
  }

  // ---- The tools ----

  const HASH = /^#utilidades(\/|$)/;
  let loading = null;
  function check() {
    if (on.tools && HASH.test(location.hash)) {
      loading ??= ask("load").catch((e) => {
        loading = null;
        console.error("Utilidades:", e);
      });
      loading.then(() => dispatchEvent(new CustomEvent("lbxu-go")));
    } else if (loading) dispatchEvent(new CustomEvent("lbxu-go"));
  }
  addEventListener("hashchange", check);
  addEventListener("popstate", check);

  // In the site's own menu, as one more of its entries.
  function entry() {
    if (document.querySelector(".lbxu-entry")) return;
    const header = document.querySelector("header.site-header, #header");
    const link = header && ["/journal/", "/members/", "/lists/", "/films/"].map((p) => header.querySelector(`a[href="${p}"]`)).find(Boolean);
    if (!link) return;
    const last = link.closest("li") || link, item = last.cloneNode(true), mine = item.matches("a") ? item : item.querySelector("a");
    item.classList.add("lbxu-entry");
    item.classList.remove("selected", "-active", "main-nav-journal", "main-nav-people", "main-nav-lists", "lists-page", "main-nav-films", "films-page");
    mine.href = "#utilidades";
    mine.removeAttribute("aria-current");
    const words = [...mine.querySelectorAll("*")].filter((n) => !n.children.length && n.textContent.trim()).pop() || mine;
    words.textContent = "Utilidades";
    last.after(item);
  }

  let watching = false;
  function ready() {
    if (!document.body || document.readyState === "loading") return;
    if (on.posters && sheet.textContent && !document.head.contains(sheet)) document.head.append(sheet);
    const tick = () => {
      if (on.tools) entry();
      if (on.posters) pencil();
    };
    tick();
    check();
    if (watching) return;
    watching = true;
    let waiting = false;
    new MutationObserver(() => {
      if (waiting) return;
      waiting = true;
      setTimeout(() => {
        waiting = false;
        tick();
      }, 200);
    }).observe(document.body, { childList: true, subtree: true });
  }
  document.addEventListener("DOMContentLoaded", ready);
  browser.storage.local.get(["posters", "settings"]).then((d) => {
    chosen = d.posters || {};
    told(d.settings);
  });
})();
