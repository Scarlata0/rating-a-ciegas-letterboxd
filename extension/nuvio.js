// Firefox package only (build.sh leaves it out of Chrome's): a row in Letterboxd's panel, below Watch,
// Like and Watchlist, that opens the film in the Nuvio app through its nuvio:// links.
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

  function addButton() {
    const row = document.querySelector("#userpanel .actions-row1");
    if (!row || document.querySelector("#userpanel .lbxr-nuvio")) return;
    const href = nuvioLink();
    if (!href) return;
    // Letterboxd's own classes, so it looks like the rest of the panel's rows.
    const item = document.createElement("li");
    item.className = "lbxr-nuvio row-fill";
    const link = document.createElement("a");
    link.className = "menuitem";
    link.href = href;
    link.title = api.i18n.getMessage("nuvioTitle");
    link.textContent = "Go to Nuvio";
    item.append(link);
    row.after(item);
  }

  // The panel arrives after the page, and the film's ids are at the end of it.
  document.addEventListener("DOMContentLoaded", () => {
    addButton();
    new MutationObserver(addButton).observe(document.body, { childList: true, subtree: true });
  });
})();
