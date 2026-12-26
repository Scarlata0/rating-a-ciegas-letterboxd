// Pure helpers that turn a FilmAffinity page into { avg, votes, histogram }.
// Shared by the content script and the tests; no network access here.
(() => {
  "use strict";

  // "8,2" | "8.2" -> 8.2
  function parseScore(text) {
    const m = String(text || "").trim().match(/^(10|\d)(?:[.,](\d+))?$/);
    if (!m) return null;
    const n = parseFloat(m[1] + "." + (m[2] || "0"));
    return n >= 1 && n <= 10 ? n : null;
  }

  // "90.123 votos" | "90,123" -> 90123
  function parseVotes(text) {
    const m = String(text || "").match(/\d[\d.,\s]*/);
    const n = m ? parseInt(m[0].replace(/\D/g, ""), 10) : NaN;
    return Number.isFinite(n) ? n : null;
  }

  const value = (el) => (el ? el.getAttribute("content") || el.textContent : "");

  function parseFilm(doc, pageUrl) {
    const avg = parseScore(value(doc.querySelector('#movie-rat-avg, [itemprop="ratingValue"]')));
    const votes = parseVotes(value(doc.querySelector('[itemprop="ratingCount"], #movie-count-rat')));
    // The chart is an <img>; relative URLs are resolved against the page it came from.
    const img = [...doc.querySelectorAll("img[src]")].find((i) =>
      /histogram|rat[a-z]*[-_/]?(chart|graph|img)|(chart|graph)[-_/]?rat/i.test(i.getAttribute("src") + " " + i.id)
    );
    return { avg, votes, chartUrl: img ? new URL(img.getAttribute("src"), pageUrl).href : null };
  }

  // Reads the bar lengths off FilmAffinity's chart picture: ten horizontal bluish bars, 10 at the
  // top and 1 at the bottom. `data` is RGBA. Returns ten numbers for scores 1..10, 1 = longest bar.
  function readChart({ data, width, height }) {
    const isBar = (x, y) => {
      const i = (y * width + x) * 4;
      return data[i + 3] > 128 && data[i + 2] - data[i] > 15;
    };
    const lengths = [];
    for (let y = 0; y < height; y++) {
      let n = 0;
      for (let x = 0; x < width; x++) if (isBar(x, y)) n++;
      lengths.push(n);
    }
    const top = lengths.findIndex((n) => n > 1);
    let bottom = height - 1;
    while (bottom > top && lengths[bottom] <= 1) bottom--;
    const step = (bottom - top + 1) / 10;
    if (top < 0 || step < 4) return null;

    const bars = [];
    for (let b = 0; b < 10; b++) {
      // The middle of each bar, away from the borders that neighbouring bars share.
      const rows = lengths.slice(Math.ceil(top + (b + 0.3) * step), Math.floor(top + (b + 0.7) * step) + 1);
      rows.sort((a, c) => a - c);
      bars.push(rows[rows.length >> 1] || 0);
    }
    const max = Math.max(...bars);
    return max ? bars.reverse().map((n) => Math.round((n / max) * 1000) / 1000) : null;
  }

  globalThis.LbxrFA = { parseScore, parseVotes, parseFilm, readChart };
})();
