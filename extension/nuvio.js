// Firefox package only (build.sh leaves it out of Chrome's): a fourth button in Letterboxd's panel, next to
// Watch, Like and Watchlist, that opens the film in the Nuvio app through its nuvio:// links.
// Nuvio decides the profile: its links can't name one.
(() => {
  "use strict";

  const api = typeof browser !== "undefined" ? browser : chrome;
  if (!/^\/film\/[^/]+/.test(location.pathname)) return;

  function nuvioLink() {
    const { tmdbId, tmdbType } = document.body.dataset;
    const type = tmdbType === "tv" ? "series" : "movie";
    const imdb = document.querySelector('a[href*="imdb.com/title/tt"]')?.href.match(/tt\d+/)?.[0];
    if (imdb) return `nuvio://meta?type=${type}&id=${imdb}`;
    return /^\d+$/.test(tmdbId || "") ? `nuvio://tmdb/${type}/${tmdbId}` : null;
  }

  // Drawn like Letterboxd's own icons: same line, same color.
  function icon() {
    const make = (name, attrs) => {
      const node = document.createElementNS("http://www.w3.org/2000/svg", name);
      for (const [k, v] of Object.entries(attrs)) node.setAttribute(k, v);
      return node;
    };
    const svg = make("svg", { viewBox: "0 0 30 30", width: 30, height: 30, "aria-hidden": "true" });
    svg.append(make("circle", { cx: 15, cy: 15, r: 14 }), make("path", { d: "M12 9.5v11l9-5.5z" }));
    return svg;
  }

  function addButton() {
    const row = document.querySelector("#userpanel .actions-row1");
    if (!row || row.querySelector(".lbxr-nuvio")) return;
    const href = nuvioLink();
    if (!href) return;
    const link = document.createElement("a");
    link.className = "lbxr-nuvio";
    link.href = href;
    link.title = api.i18n.getMessage("nuvioTitle");
    const label = document.createElement("span");
    label.textContent = "Go to Nuvio";
    link.append(icon(), label);
    row.append(link);
    row.classList.add("lbxr-has-nuvio");
  }

  // The panel arrives after the page, and the film's ids are at the end of it.
  document.addEventListener("DOMContentLoaded", () => {
    addButton();
    new MutationObserver(addButton).observe(document.body, { childList: true, subtree: true });
  });
})();
