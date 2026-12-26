// Runs only on IMDb's own ratings page, when the user opens it, and only if IMDb is turned on in the options.
// Keeps the votes per score that the page already shows, so Letterboxd's page can draw them. Makes no requests.
(async () => {
  "use strict";
  const api = typeof browser !== "undefined" ? browser : chrome;
  const storage = (method, arg) => new Promise((resolve) => api.storage.local[method](arg, resolve));

  const id = (location.pathname.match(/\/title\/(tt\d+)\/ratings/) || [])[1];
  let chart;
  try {
    chart = JSON.parse(document.getElementById("__NEXT_DATA__").textContent).props.pageProps.contentData.histogramData;
  } catch {
    return; // Not the ratings page itself, such as a robot check.
  }
  if (!id || !chart || chart.titleId !== id) return;
  const counts = Array(10).fill(0);
  for (const { rating, voteCount } of chart.histogramValues || []) {
    if (Number.isInteger(rating) && rating >= 1 && rating <= 10) counts[rating - 1] = Number(voteCount) || 0;
  }
  if (!counts.some(Boolean)) return;

  const { settings, imdbCharts = {} } = await storage("get", ["settings", "imdbCharts"]);
  if (!settings?.sources?.includes("imdb")) return;
  imdbCharts[id] = { counts, at: Date.now() };
  const newest = Object.entries(imdbCharts).sort((a, b) => b[1].at - a[1].at).slice(0, 300);
  await storage("set", { imdbCharts: Object.fromEntries(newest) });
})();
