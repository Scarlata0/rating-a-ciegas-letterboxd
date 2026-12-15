const api = typeof browser !== "undefined" ? browser : chrome;
const DEFAULT_SETTINGS = { hideReviewStars: true, rememberReveals: false };
const $ = (id) => document.getElementById(id);
const t = (key, ...subs) => api.i18n.getMessage(key, subs.map(String));

document.documentElement.lang = api.i18n.getUILanguage();
document.querySelectorAll("[data-i18n]").forEach((el) => { el.textContent = t(el.dataset.i18n); });
document.title = t("extShortName");

function render(data) {
  const s = { ...DEFAULT_SETTINGS, ...(data.settings || {}) };
  $("hideReviewStars").checked = s.hideReviewStars;
  $("rememberReveals").checked = s.rememberReveals;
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
  const settings = { hideReviewStars: $("hideReviewStars").checked, rememberReveals: $("rememberReveals").checked };
  api.storage.local.set({ settings }, load);
}

$("hideReviewStars").addEventListener("change", saveSettings);
$("rememberReveals").addEventListener("change", saveSettings);
$("relock").addEventListener("click", () => api.storage.local.set({ revealed: { _relock: Date.now() } }, () => api.storage.local.set({ revealed: {} }, load)));
load();
