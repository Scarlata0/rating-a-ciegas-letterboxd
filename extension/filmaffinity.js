// Pure helpers that turn a FilmAffinity page into { avg, votes, histogram }.
// No network access here.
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

  // The chart is drawn by an inline script: new RatingBars($('#rat-disp'), [20,70,100,…]).
  // Values are bar lengths from 0 to 100, for scores 10 down to 1. Returned here from 1 to 10, as 0..1.
  function parseHistogram(html) {
    const m = String(html).match(/RatingBars\([^[\]]*\[([\d.,\s]+)\]/);
    const values = m ? m[1].split(",").map(Number) : [];
    const max = Math.max(...values);
    if (values.length !== 10 || !(max > 0)) return null;
    return values.reverse().map((n) => n / max);
  }

  function parseFilm(doc, html) {
    return {
      avg: parseScore(value(doc.querySelector("#movie-rat-avg"))),
      votes: parseVotes(value(doc.querySelector('#rat-avg-container [itemprop="ratingCount"]'))),
      histogram: parseHistogram(html),
    };
  }

  globalThis.LbxrFA = { parseScore, parseVotes, parseHistogram, parseFilm };
})();
