// Turns the pages of each site into the same shape. No network access here.
//   { scores: [{ label?, value, max, percent? }], votes?, histogram? }  or null when the film has no rating.
(() => {
  "use strict";

  const number = (text) => {
    const n = parseFloat(String(text ?? "").replace(",", "."));
    return Number.isFinite(n) ? n : null;
  };
  // "71.651" | "2,472" -> 71651 | 2472
  const integer = (text) => parseInt(String(text ?? "").replace(/\D/g, ""), 10) || 0;
  const value = (el) => (el ? el.getAttribute("content") || el.textContent.trim() : "");
  const json = (doc, selector) => {
    try {
      return JSON.parse(doc.querySelector(selector).textContent);
    } catch {
      return null;
    }
  };

  // The chart is drawn by an inline script: new RatingBars($('#rat-disp'), [20,70,100,…]).
  // Values are bar lengths from 0 to 100, for scores 10 down to 1. Returned here from 1 to 10, as 0..1.
  function filmAffinityHistogram(html) {
    const m = html.match(/RatingBars\([^[\]]*\[([\d.,\s]+)\]/);
    const values = m ? m[1].split(",").map(Number) : [];
    const max = Math.max(...values);
    return values.length === 10 && max > 0 ? values.reverse().map((n) => n / max) : null;
  }

  function filmaffinity(doc, html) {
    if (!doc.querySelector("#main-title")) throw new Error("not a film page");
    const avg = number(value(doc.querySelector("#movie-rat-avg")));
    if (!avg) return null;
    return {
      scores: [{ value: avg, max: 10 }],
      votes: integer(value(doc.querySelector('#rat-avg-container [itemprop="ratingCount"]'))),
      histogram: filmAffinityHistogram(html),
    };
  }

  function rottentomatoes(doc) {
    const card = json(doc, "#media-scorecard-json");
    if (!card) throw new Error("not a film page");
    const scores = [
      ["Tomatometer", card.criticsScore],
      ["Popcornmeter", card.audienceScore],
    ]
      .map(([label, s]) => ({ label, value: number(s && s.scorePercent), max: 100, percent: true }))
      .filter((s) => s.value !== null);
    return scores.length ? { scores } : null;
  }

  // The page state is a flat array where objects point to other entries by index.
  function metacritic(doc) {
    const data = json(doc, "#__NUXT_DATA__");
    if (!Array.isArray(data)) throw new Error("not a film page");
    const canonical = doc.querySelector('link[rel="canonical"], meta[property="og:url"]');
    const path = canonical && (canonical.getAttribute("href") || canonical.content || "").match(/\/(?:movie|tv)\/[^/?#]+/);
    if (!path) throw new Error("not a film page");
    const score = (label, kind, max) => {
      const stats = data.find((x) => x && x.positiveCount !== undefined && data[x.url] === `${path[0]}/${kind}/`);
      const n = stats ? number(data[stats.score]) : null;
      return n ? { label, value: n, max } : null;
    };
    const scores = [score("Metascore", "critic-reviews", 100), score("User score", "user-reviews", 10)].filter(Boolean);
    return scores.length ? { scores } : null;
  }

  globalThis.LbxrParsers = { filmaffinity, rottentomatoes, metacritic };
})();
