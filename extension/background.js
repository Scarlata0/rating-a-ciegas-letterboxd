// Fetches FilmAffinity data for the content script, which can't make cross-origin requests itself.
// It only accepts the four fixed requests below, and never contacts a host other than Wikidata and FilmAffinity.
"use strict";

const api = typeof browser !== "undefined" ? browser : chrome;
const FA = "https://www.filmaffinity.com";
// Chrome runs this file as a service worker; Firefox loads filmaffinity.js first (see manifest).
if (typeof LbxrFA === "undefined") importScripts("filmaffinity.js");

async function get(url, accept) {
  const res = await fetch(url, {
    credentials: "omit",
    referrerPolicy: "no-referrer",
    headers: { Accept: accept },
    signal: AbortSignal.timeout(15000),
  });
  if (!res.ok) throw new Error("HTTP " + res.status);
  return res;
}

const region = (lang) => (lang === "es" ? "es" : "us");

const handlers = {
  // IMDb / TMDB / Letterboxd id -> FilmAffinity id, through Wikidata.
  async resolve({ imdb, tmdb, slug }) {
    const by = [];
    if (/^tt\d+$/.test(imdb || "")) by.push(`{ ?f wdt:P345 "${imdb}" }`);
    if (/^\d+$/.test(tmdb || "")) by.push(`{ ?f wdt:P4947 "${tmdb}" }`);
    if (/^[a-z0-9-]+$/.test(slug || "")) by.push(`{ ?f wdt:P6127 "${slug}" }`);
    if (!by.length) return [];
    const query = `SELECT DISTINCT ?id WHERE { ${by.join(" UNION ")} ?f wdt:P480 ?id }`;
    const url = "https://query.wikidata.org/sparql?format=json&query=" + encodeURIComponent(query);
    const json = await (await get(url, "application/sparql-results+json")).json();
    return json.results.bindings.map((b) => b.id.value).filter((id) => /^\d+$/.test(id));
  },

  async film({ id, lang }) {
    if (!/^\d+$/.test(id)) throw new Error("bad id");
    const res = await get(`${FA}/${region(lang)}/film${id}.html`, "text/html");
    return { url: res.url, html: await res.text() };
  },

  async search({ title, lang }) {
    const url = `${FA}/${region(lang)}/search.php?stype=title&stext=${encodeURIComponent(String(title).slice(0, 200))}`;
    const res = await get(url, "text/html");
    return { url: res.url, html: await res.text() };
  },

  // FilmAffinity only publishes the vote distribution as a picture, so the bars are measured here.
  async chart({ url }) {
    const u = new URL(url);
    if (u.protocol !== "https:" || !/(^|\.)filmaffinity\.com$/.test(u.hostname)) throw new Error("bad host");
    const bitmap = await createImageBitmap(await (await get(u.href, "image/*")).blob());
    const { width, height } = bitmap;
    if (width > 2000 || height > 2000) throw new Error("bad size");
    const ctx = new OffscreenCanvas(width, height).getContext("2d");
    ctx.drawImage(bitmap, 0, 0);
    return LbxrFA.readChart(ctx.getImageData(0, 0, width, height));
  },
};

api.runtime.onMessage.addListener((msg, sender, sendResponse) => {
  if (sender.id !== api.runtime.id || !msg || !Object.hasOwn(handlers, msg.fa)) return false;
  handlers[msg.fa](msg).then(
    (data) => sendResponse({ ok: true, data }),
    (err) => sendResponse({ ok: false, error: String((err && err.message) || err) })
  );
  return true;
});
