// Makes the requests to other sites for the content script, which can't make them itself.
// It only accepts the fixed requests below, and never contacts a host that isn't listed here.
"use strict";

const api = typeof browser !== "undefined" ? browser : chrome;
const DAY = 864e5;

const region = (lang) => (lang === "es" ? "es" : "us");
const FILM_PAGES = {
  filmaffinity: { id: /^\d+$/, url: (id, lang) => `https://www.filmaffinity.com/${region(lang)}/film${id}.html` },
  rottentomatoes: { id: /^(m|tv)\/[\w-]+$/, url: (id) => `https://www.rottentomatoes.com/${id}` },
  metacritic: { id: /^(movie|tv)\/[\w!-]+$/, url: (id) => `https://www.metacritic.com/${id}/` },
};
const WIKIDATA = "https://query.wikidata.org/sparql";
const IMDB_RATINGS = "https://datasets.imdbws.com/title.ratings.tsv.gz";

async function get(url, accept, timeout = 15000, post = {}) {
  const origin = new URL(url).origin + "/*";
  if (!(await new Promise((ok) => api.permissions.contains({ origins: [origin] }, ok)))) throw new Error("permission");
  const res = await fetch(url, {
    credentials: "omit",
    referrerPolicy: "no-referrer",
    ...post,
    headers: { Accept: accept, ...post.headers },
    signal: AbortSignal.timeout(timeout),
  });
  // 202 is what a "prove you're not a robot" page comes with.
  if (res.status !== 200) throw new Error("HTTP " + res.status);
  return res;
}

const page = async (url) => {
  const res = await get(url, "text/html");
  return { url: res.url, html: await res.text() };
};

// IMDb publishes every rating in one daily file (about 9 MB), which is kept for a week.
async function loadImdbRatings() {
  const cache = await caches.open("imdb").catch(() => null); // Not available in some private modes.
  const hit = cache && (await cache.match(IMDB_RATINGS));
  if (hit && Date.now() - Number(hit.headers.get("x-saved")) < 7 * DAY) return hit.arrayBuffer();
  try {
    const data = await (await get(IMDB_RATINGS, "*/*", 120000)).arrayBuffer();
    if (cache) await cache.put(IMDB_RATINGS, new Response(data, { headers: { "x-saved": String(Date.now()) } })).catch(() => {});
    return data;
  } catch (err) {
    if (hit) return hit.arrayBuffer();
    throw err;
  }
}

let imdbFile = null; // Shared by tabs that ask at the same time.
const imdbRatings = () => (imdbFile ??= loadImdbRatings().finally(() => { imdbFile = null; }));

// Average, votes and votes per score (1 to 10) of one title. null when it has no rating.
// IMDb only allows limited, private and non-commercial use of this API.
const IMDB_QUERY = `query ($id: ID!) {
  title(id: $id) {
    ratingsSummary { aggregateRating voteCount }
    aggregateRatingsBreakdown { histogram { histogramValues { rating voteCount } } }
  }
}`;
async function imdbFromApi(id) {
  const res = await get("https://api.graphql.imdb.com/", "application/json", 15000, {
    method: "POST",
    headers: { "Content-Type": "application/json", "x-imdb-client-name": "blind-rating-for-letterboxd" },
    body: JSON.stringify({ query: IMDB_QUERY, variables: { id } }),
  });
  const title = (await res.json())?.data?.title;
  if (!title) throw new Error("no data");
  const { aggregateRating: avg, voteCount: votes } = title.ratingsSummary || {};
  if (!avg) return null;
  const counts = Array(10).fill(0);
  for (const v of title.aggregateRatingsBreakdown?.histogram?.histogramValues || []) {
    if (v.rating >= 1 && v.rating <= 10) counts[v.rating - 1] = v.voteCount;
  }
  return { avg, votes, counts: counts.some(Boolean) ? counts : null };
}

// Rows of a Wikidata query, as plain objects.
async function wikidata(query) {
  const res = await get(WIKIDATA, "application/sparql-results+json", 20000, {
    method: "POST",
    headers: { "Content-Type": "application/x-www-form-urlencoded" },
    body: "query=" + encodeURIComponent(query),
  });
  return (await res.json()).results.bindings.map((r) => Object.fromEntries(Object.entries(r).map(([k, v]) => [k, v.value])));
}

const TOOLS = ["lib", "atlas", "choose", "facts", "routes", "tools"].map((f) => `tools/${f}.js`);

const handlers = {

  // The tools weigh more than the rest together, so a page only gets them when they're opened.
  async load(msg, tab) {
    await api.scripting.executeScript({ target: { tabId: tab.id }, files: TOOLS });
  },

  // The films of the map, as text: Chrome's messages can't carry bytes.
  async atlas() {
    const bytes = new Uint8Array(await (await fetch(api.runtime.getURL("tools/atlas.bin"))).arrayBuffer());
    let text = "";
    for (let i = 0; i < bytes.length; i += 32768) text += String.fromCharCode(...bytes.subarray(i, i + 32768));
    return btoa(text);
  },

  // Prizes, subjects and what the films are based on.
  async facts({ ids }) {
    const values = ids.filter((i) => /^tt\d+$/.test(i)).slice(0, 120).map((i) => `"${i}"`).join(" ");
    if (!values) return [];
    // In the order it's written: left to itself, Wikidata chooses one that can take a minute.
    return wikidata(`SELECT DISTINCT ?i ?k ?l ?w WHERE { hint:Query hint:optimizer "None" . VALUES ?i { ${values} } ?f wdt:P345 ?i .
      { VALUES (?p ?k) { (wdt:P166 "won") (wdt:P1411 "up") (wdt:P921 "about") (wdt:P144 "from") } ?f ?p ?v . }
      UNION { ?s pq:P1686 ?f ; ps:P166 ?v . ?h p:P166 ?s ; wdt:P31 wd:Q5 ; rdfs:label ?w . FILTER(LANG(?w) IN ("es", "mul")) BIND("won" AS ?k) }
      ?v rdfs:label ?l . FILTER(LANG(?l) = "es") }`);
  },

  // Original language of films, by their name in Letterboxd's addresses.
  async languages({ slugs }) {
    const values = slugs.filter((s) => /^[a-z0-9-]+$/.test(s)).slice(0, 400).map((s) => `"${s}"`).join(" ");
    return values ? wikidata(`SELECT DISTINCT ?s ?c WHERE { VALUES ?s { ${values} } ?f wdt:P6127 ?s ; wdt:P364 ?l . ?l wdt:P218 ?c . }`) : [];
  },

  // The page of TMDB with a film's posters, when choosing one.
  async tmdb({ type, id, language }) {
    if (!/^(movie|tv)$/.test(type) || !/^\d+$/.test(id) || !/^[A-Za-z-]{2,7}$/.test(language)) throw new Error("bad id");
    return (await get(`https://www.themoviedb.org/${type}/${id}/images/posters?image_language=${language}`, "text/html", 20000)).text();
  },

  // IMDb / TMDB / Letterboxd id -> the film's id on every site, through Wikidata.
  async resolve({ imdb, tmdb, slug }) {
    const by = [];
    if (/^tt\d+$/.test(imdb || "")) by.push(`{ ?f wdt:P345 "${imdb}" }`);
    if (/^\d+$/.test(tmdb || "")) by.push(`{ ?f wdt:P4947 "${tmdb}" }`);
    if (/^[a-z0-9-]+$/.test(slug || "")) by.push(`{ ?f wdt:P6127 "${slug}" }`);
    if (!by.length) return {};
    const props = { filmaffinity: "P480", imdb: "P345", rottentomatoes: "P1258", metacritic: "P1712" };
    const optional = Object.entries(props).map(([k, p]) => `OPTIONAL { ?f wdt:${p} ?${k} }`).join(" ");
    const query = `SELECT DISTINCT * WHERE { { SELECT DISTINCT ?f WHERE { ${by.join(" UNION ")} } } ${optional} }`;
    const res = await get(`${WIKIDATA}?format=json&query=${encodeURIComponent(query)}`, "application/sparql-results+json");
    const ids = {};
    for (const row of (await res.json()).results.bindings) {
      for (const k of Object.keys(props)) if (row[k]) ids[k] ??= row[k].value;
    }
    return ids;
  },

  async film({ source, id, lang }) {
    const site = Object.hasOwn(FILM_PAGES, source) && FILM_PAGES[source];
    if (!site || !site.id.test(id)) throw new Error("bad id");
    return page(site.url(id, lang));
  },

  async searchFilmAffinity({ title, lang }) {
    const text = encodeURIComponent(String(title).slice(0, 200));
    return page(`https://www.filmaffinity.com/${region(lang)}/search.php?stype=title&stext=${text}`);
  },

  async imdb({ id }) {
    if (!/^tt\d+$/.test(id)) throw new Error("bad id");
    try {
      return await imdbFromApi(id);
    } catch {
      // Without access or an answer, the public file still has the average and votes.
    }
    const lines = new Blob([await imdbRatings()]).stream()
      .pipeThrough(new DecompressionStream("gzip"))
      .pipeThrough(new TextDecoderStream())
      .getReader();
    const wanted = `\n${id}\t`;
    let text = "";
    for (;;) {
      const { value, done } = await lines.read();
      text += value || "";
      const at = text.indexOf(wanted);
      const end = at < 0 ? -1 : text.indexOf("\n", at + 1);
      if (end > 0 || (done && at >= 0)) {
        lines.cancel().catch(() => {});
        const [, avg, votes] = text.slice(at + 1, end > 0 ? end : undefined).split("\t");
        return { avg: Number(avg), votes: Number(votes) };
      }
      if (done) return null;
      if (at < 0) text = text.slice(-wanted.length);
    }
  },
};

api.runtime.onMessage.addListener((msg, sender, sendResponse) => {
  if (sender.id !== api.runtime.id || !msg || !Object.hasOwn(handlers, msg.ask)) return false;
  handlers[msg.ask](msg, sender.tab).then(
    (data) => sendResponse({ ok: true, data }),
    (err) => sendResponse({ ok: false, error: String((err && err.message) || err) })
  );
  return true;
});
