const api = typeof browser !== "undefined" ? browser : chrome;
const DEFAULT_SETTINGS = { hideReviewStars: true, rememberReveals: false, sources: ["filmaffinity"] };
const SITES = {
  filmaffinity: ["https://*.filmaffinity.com/*", "https://query.wikidata.org/*"],
  imdb: ["https://api.graphql.imdb.com/*", "https://datasets.imdbws.com/*"],
  rottentomatoes: ["https://*.rottentomatoes.com/*", "https://query.wikidata.org/*"],
  metacritic: ["https://*.metacritic.com/*", "https://query.wikidata.org/*"],
};
const EXTRAS = { origins: ["https://letterboxd.com/*", "https://www.themoviedb.org/*", "https://query.wikidata.org/*"] };
const access = (sources) => ({ origins: [...new Set(sources.flatMap((s) => SITES[s]))] });
const sourceBoxes = () => [...document.querySelectorAll('input[name="source"]')];
const chosen = () => sourceBoxes().filter((b) => b.checked).map((b) => b.value);
const $ = (id) => document.getElementById(id);
const t = (key, ...subs) => api.i18n.getMessage(key, subs.map(String));

document.documentElement.lang = api.i18n.getUILanguage();
document.querySelectorAll("[data-i18n]").forEach((el) => { el.textContent = t(el.dataset.i18n); });
document.title = t("extShortName");

function render(data) {
  const s = { ...DEFAULT_SETTINGS, ...(data.settings || {}) };
  $("hideReviewStars").checked = s.hideReviewStars;
  $("rememberReveals").checked = s.rememberReveals;
  sourceBoxes().forEach((b) => { b.checked = s.sources.includes(b.value); });
  $("imdbCredit").hidden = !s.sources.includes("imdb");
  // Firefox lets the user withhold site access, and doesn't grant new sites on update.
  if (!s.sources.length) $("grant").hidden = true;
  else api.permissions.contains(access(s.sources), (ok) => { $("grant").hidden = ok; });
  $("posters").checked = s.posters ?? true;
  $("tools").checked = s.tools ?? /^es\b/.test(api.i18n.getUILanguage()); // Only in Spanish for now.
  api.permissions.contains(EXTRAS, (ok) => {
    $("grantExtras").hidden = ok || !($("posters").checked || $("tools").checked);
    $("openTools").hidden = !$("tools").checked || !$("grantExtras").hidden;
  });
  const revealed = Object.keys(data.revealed || {}).filter((k) => k !== "_relock").length;
  $("count").textContent = revealed ? t("revealedCount", revealed) : "";
  $("relock").disabled = !s.rememberReveals && revealed === 0;
  const watched = Object.keys(data.watched || {}).length;
  $("watchedCount").textContent = watched ? t("watchedCount", watched) : "";
}

function load() {
  api.storage.local.get(["settings", "revealed", "watched"], (data) => render(data || {}));
}

function saveSettings() {
  const settings = { hideReviewStars: $("hideReviewStars").checked, rememberReveals: $("rememberReveals").checked, sources: chosen(), posters: $("posters").checked, tools: $("tools").checked, savedAt: Date.now() };
  api.storage.local.set({ settings }, load);
}

$("hideReviewStars").addEventListener("change", saveSettings);
$("rememberReveals").addEventListener("change", saveSettings);
$("posters").addEventListener("change", saveSettings);
$("tools").addEventListener("change", saveSettings);
$("openTools").addEventListener("click", () => {
  api.tabs.create({ url: "https://letterboxd.com/#utilidades" });
  window.close();
});
$("grantExtras").addEventListener("click", () => api.permissions.request(EXTRAS, load));
sourceBoxes().forEach((box) => box.addEventListener("change", () => {
  // Saved before asking: Firefox may close this popup while its permission prompt is open.
  saveSettings();
  if (box.checked) {
    api.permissions.request(access([box.value]), (ok) => {
      if (!ok) box.checked = false;
      saveSettings();
    });
  }
}));
$("grant").addEventListener("click", () => api.permissions.request(access(chosen()), saveSettings));
$("relock").addEventListener("click", () => api.storage.local.set({ revealed: { _relock: Date.now() } }, () => api.storage.local.set({ revealed: {} }, load)));
load();
