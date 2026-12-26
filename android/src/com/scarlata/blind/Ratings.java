package com.scarlata.blind;

import android.annotation.SuppressLint;
import android.app.AlertDialog;
import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.content.SharedPreferences;
import android.graphics.Typeface;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.GradientDrawable;
import android.net.Uri;
import android.os.Handler;
import android.os.Looper;
import android.text.SpannableString;
import android.text.style.RelativeSizeSpan;
import android.util.TypedValue;
import android.view.Gravity;
import android.view.MotionEvent;
import android.view.View;
import android.webkit.WebResourceRequest;
import android.webkit.WebResourceResponse;
import android.webkit.WebView;
import android.webkit.WebViewClient;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.RelativeLayout;
import android.widget.TextView;

import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

import java.io.BufferedReader;
import java.io.ByteArrayInputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.io.OutputStream;
import java.net.HttpURLConnection;
import java.net.URL;
import java.net.URLEncoder;
import java.text.NumberFormat;
import java.util.ArrayList;
import java.util.Collections;
import java.util.HashSet;
import java.util.List;
import java.util.Locale;
import java.util.Scanner;
import java.util.Set;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import java.util.zip.GZIPInputStream;

/**
 * Blocks with the ratings from other sites, shown under Letterboxd's own rating once that is
 * visible. Nothing is requested while the rating is hidden. Only FilmAffinity is on by default.
 *
 * Source of android/smali/com/scarlata/blind/Ratings*.smali: run android/build-smali.sh after
 * editing. The app's own classes are reached by reflection, so any mismatch just hides the blocks.
 */
public final class Ratings {
    private static final String TAG = "lbxr-ext";
    private static final String FA = "https://www.filmaffinity.com/es/";
    private static final String IMDB_API = "https://api.graphql.imdb.com/";
    private static final String IMDB_RATINGS = "https://datasets.imdbws.com/title.ratings.tsv.gz";
    private static final long DAY = 86400000L;
    private static final Handler MAIN = new Handler(Looper.getMainLooper());
    private static final Locale ES = new Locale("es");
    private static final String REGULAR = "graphik_app_regular";
    private static final String SEMIBOLD = "graphik_app_semibold";
    private static final String EXTRA_LIGHT = "graphik_app_extra_light";
    private static final int STAR = 11; // Side of Letterboxd's star icons, in sp.
    private static final int PAD = 10; // Space inside each site's box, in dp.
    private static final int GREEN = 0xff00e054; // Letterboxd's.

    /*
     * Each reader runs in the site's page and returns
     * { found: is it a film page, scores: [{ label?, value, max, percent? }], votes?, bars?: from 1 to 10 }
     */
    static final String READ_FILMAFFINITY = "(function(){"
            + "var a=document.querySelector('#movie-rat-avg');"
            + "var c=document.querySelector('#rat-avg-container [itemprop=ratingCount]');"
            // An inline script draws the chart, with the values for scores 10 down to 1.
            + "var m=document.documentElement.innerHTML.match(/RatingBars\\([^\\[\\]]*\\[([\\d.,\\s]+)\\]/);"
            + "var v=a?parseFloat(a.getAttribute('content')):0;"
            + "return {found:!!document.querySelector('#main-title'),scores:v?[{value:v,max:10}]:[],"
            + "votes:c?parseInt(c.getAttribute('content'),10):0,"
            + "bars:m?m[1].split(',').map(Number).reverse():null}})()";

    static final String READ_ROTTENTOMATOES = "(function(){"
            + "var e=document.querySelector('#media-scorecard-json');if(!e)return {found:false};"
            + "var c=JSON.parse(e.textContent),s=[];"
            + "[['Tomatometer',c.criticsScore],['Popcornmeter',c.audienceScore]].forEach(function(x){"
            + "var v=parseFloat(x[1]&&x[1].scorePercent);if(!isNaN(v))s.push({label:x[0],value:v,max:100,percent:true})});"
            + "return {found:true,scores:s}})()";

    // The page state is a flat array where objects point to other entries by index.
    static final String READ_METACRITIC = "(function(){"
            + "var e=document.querySelector('#__NUXT_DATA__'),p=location.pathname.match(/^\\/(?:movie|tv)\\/[^\\/]+/);"
            + "if(!e||!p)return {found:false};var d=JSON.parse(e.textContent),s=[];"
            + "[['Metascore','critic-reviews',100],['Usuarios','user-reviews',10]].forEach(function(k){"
            + "var x=d.find(function(o){return o&&o.positiveCount!==undefined&&d[o.url]===p[0]+'/'+k[1]+'/'});"
            + "var v=x?parseFloat(d[x.score]):0;if(v)s.push({label:k[0],value:v,max:k[2]})});"
            + "return {found:true,scores:s}})()";

    private static final Source[] SOURCES = {
            new Source("filmaffinity", "FilmAffinity", "P480", "\\d+", FA + "film%s.html", READ_FILMAFFINITY,
                    FA + "search.php?stype=title&stext=%s", 0xff4682b4, 0xffffffff, 0xff5fa8e0),
            new Source("imdb", "IMDb", "P345", "tt\\d+", "https://www.imdb.com/title/%s/ratings/", null,
                    "https://www.imdb.com/find/?q=%s", 0xfff5c518, 0xff000000, 0xfff5c518),
            new Source("rottentomatoes", "Rotten Tomatoes", "P1258", "(m|tv)/[\\w-]+", "https://www.rottentomatoes.com/%s",
                    READ_ROTTENTOMATOES, "https://www.rottentomatoes.com/search?search=%s", 0xfffa320a, 0xffffffff, 0),
            new Source("metacritic", "Metacritic", "P1712", "(movie|tv)/[\\w!-]+", "https://www.metacritic.com/%s/",
                    READ_METACRITIC, "https://www.metacritic.com/search/%s/", 0xff14b8a6, 0xff000000, 0),
    };

    private Ratings() {}

    static final class Source {
        final String key, name, property, idPattern, page, reader, search;
        final int badge, badgeText, star;

        Source(String key, String name, String property, String idPattern, String page, String reader,
               String search, int badge, int badgeText, int star) {
            this.key = key;
            this.name = name;
            this.property = property;
            this.idPattern = idPattern;
            this.page = page;
            this.reader = reader;
            this.search = search;
            this.badge = badge;
            this.badgeText = badgeText;
            this.star = star;
        }

        String link(Film film, String id) {
            return id == null || id.isEmpty() ? String.format(search, Uri.encode(film.title)) : String.format(page, id);
        }
    }

    /** Called by Blind every time the rating is shown. Safe to call repeatedly. */
    public static void attach(Object fragment, LinearLayout root) {
        try {
            frameLetterboxd(fragment, root);
        } catch (Throwable ignored) {
        }
        try {
            if (root.findViewWithTag(TAG) != null) return;
            LinearLayout all = column(root.getContext());
            all.setTag(TAG);
            int side = dp(root.getContext(), 16);
            LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(-1, -2);
            lp.setMargins(side, 0, side, dp(root.getContext(), 4));
            root.addView(all, lp);
            waitForFilm(fragment, all, 0);
        } catch (Throwable ignored) {
            // Never break the app's own page.
        }
    }

    /** Gives Letterboxd's own row the same box, label and vote count as ours. Runs on every update of the row. */
    private static void frameLetterboxd(Object fragment, LinearLayout root) throws Exception {
        Context c = root.getContext();
        List<?> data = (List<?>) call(call(fragment, "getHistogramable$app"), "getRatingsHistogram");
        if (data == null || data.isEmpty()) return;
        JSONArray bars = new JSONArray();
        long votes = 0;
        for (Object bar : data) {
            bars.put(((Number) call(bar, "getNormalizedWeight")).doubleValue());
            votes += ((Number) call(bar, "getCount")).longValue();
        }
        LinearLayout row = (LinearLayout) root.findViewById(id(c, "oneStarRating")).getParent();
        TextView count = root.findViewWithTag(TAG + "-votes");
        TextView label = root.findViewWithTag(TAG + "-label");
        if (count == null) {
            row.setBackground(outline(c, GREEN));
            if (row.getId() == View.NO_ID) row.setId(View.generateViewId());
            label = badge(c, "Letterboxd", GREEN, 0xff14181c);
            label.setTag(TAG + "-label");
            RelativeLayout.LayoutParams at = new RelativeLayout.LayoutParams(-2, -2);
            at.addRule(RelativeLayout.ALIGN_TOP, row.getId());
            at.addRule(RelativeLayout.ALIGN_START, row.getId());
            at.setMargins(dp(c, PAD), dp(c, PAD), 0, 0);
            ((RelativeLayout) row.getParent()).addView(label, at);

            TextView average = root.findViewById(id(c, "averageRating"));
            average.setTextAlignment(View.TEXT_ALIGNMENT_GRAVITY);
            average.setGravity(Gravity.CENTER_HORIZONTAL);
            LinearLayout score = (LinearLayout) average.getParent();
            count = votesText(c);
            count.setTag(TAG + "-votes");
            score.addView(count, 1);
            score.getLayoutParams().width = scoreWidth(c);
            LinearLayout.LayoutParams stars = (LinearLayout.LayoutParams) root.findViewById(id(c, "ratingView")).getLayoutParams();
            stars.width = 5 * sp(c, STAR);
            stars.gravity = Gravity.CENTER_HORIZONTAL;
            score.requestLayout();
        }
        count.setText(votes(votes));
        int pad = dp(c, PAD);
        row.setPadding(pad, pad + headroom(row, label, bars), pad, pad);
    }

    private static void waitForFilm(final Object fragment, final LinearLayout all, final int tries) {
        try {
            Object model = null;
            for (java.lang.reflect.Method m : fragment.getClass().getDeclaredMethods()) {
                if (m.getName().endsWith("getModel") && m.getParameterTypes().length <= 1) {
                    m.setAccessible(true);
                    model = m.getParameterTypes().length == 0 ? m.invoke(fragment) : m.invoke(null, fragment);
                    break;
                }
            }
            Object film = call(call(model, "getFilm"), "getValue");
            if (film != null) {
                fill(all, new Film(film));
                return;
            }
        } catch (Throwable e) {
            return;
        }
        if (tries < 20) {
            MAIN.postDelayed(new Runnable() {
                @Override public void run() { waitForFilm(fragment, all, tries + 1); }
            }, 500);
        }
    }

    static final class Film {
        String key = "", imdb = "", tmdb = "", title = "", original = "";
        int year;
        private JSONObject ids;

        Film() {}

        Film(Object film) throws Exception {
            key = String.valueOf(call(film, "getId"));
            title = String.valueOf(call(film, "getName"));
            Object o = call(film, "getOriginalName");
            if (o != null) original = o.toString();
            Object y = call(film, "getReleaseYear");
            if (y != null) year = ((Number) y).intValue();
            Object links = call(film, "getLinks");
            if (links instanceof List) {
                for (Object link : (List<?>) links) {
                    String url = String.valueOf(call(link, "getUrl"));
                    Matcher m = Pattern.compile("imdb\\.com/title/(tt\\d+)").matcher(url);
                    if (m.find()) imdb = m.group(1);
                    m = Pattern.compile("themoviedb\\.org/movie/(\\d+)").matcher(url);
                    if (m.find()) tmdb = m.group(1);
                }
            }
        }

        /** The film's id on a site, through Wikidata; null if it isn't linked there. */
        synchronized String idOn(Source source) throws Exception {
            if (source.key.equals("imdb") && !imdb.isEmpty()) return imdb;
            if (ids == null) ids = resolve(this);
            String id = ids.optString(source.key);
            return id.matches(source.idPattern) ? id : null;
        }
    }

    // ---- Options ----

    private static Set<String> chosen(Context c) {
        return c.getSharedPreferences("lbxr_options", Context.MODE_PRIVATE)
                .getStringSet("sources", Collections.singleton("filmaffinity"));
    }

    private static void fill(final LinearLayout all, final Film film) {
        Context c = all.getContext();
        all.removeAllViews();
        Set<String> chosen = chosen(c);
        for (Source source : SOURCES) {
            if (!chosen.contains(source.key)) continue;
            LinearLayout box = column(c);
            LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(-1, -2);
            lp.setMargins(0, dp(c, 10), 0, 0);
            box.setBackground(outline(c, source.star != 0 ? source.star : source.badge));
            box.setPadding(dp(c, PAD), dp(c, PAD), dp(c, PAD), dp(c, PAD));
            all.addView(box, lp);
            start(film, source, box);
        }
        TextView options = text(c, "⚙ Notas de otras webs", 0xff667788, 12, REGULAR);
        options.setPadding(0, dp(c, 14), 0, dp(c, 8));
        options.setOnClickListener(new View.OnClickListener() {
            @Override public void onClick(View v) { choose(all, film); }
        });
        all.addView(options);
    }

    private static void choose(final LinearLayout all, final Film film) {
        final Context c = all.getContext();
        final Set<String> picked = new HashSet<>(chosen(c));
        String[] names = new String[SOURCES.length];
        boolean[] on = new boolean[SOURCES.length];
        for (int i = 0; i < SOURCES.length; i++) {
            names[i] = SOURCES[i].name;
            on[i] = picked.contains(SOURCES[i].key);
        }
        new AlertDialog.Builder(c, android.R.style.Theme_DeviceDefault_Dialog_Alert)
                .setTitle("Notas de otras webs")
                .setMultiChoiceItems(names, on, new DialogInterface.OnMultiChoiceClickListener() {
                    @Override public void onClick(DialogInterface d, int i, boolean checked) {
                        if (checked) picked.add(SOURCES[i].key);
                        else picked.remove(SOURCES[i].key);
                    }
                })
                .setNegativeButton("Cancelar", null)
                .setPositiveButton("Guardar", new DialogInterface.OnClickListener() {
                    @Override public void onClick(DialogInterface d, int which) {
                        c.getSharedPreferences("lbxr_options", Context.MODE_PRIVATE).edit().putStringSet("sources", picked).apply();
                        fill(all, film);
                    }
                })
                .show();
    }

    // ---- Looking the film up ----

    private static void start(final Film film, final Source source, final LinearLayout box) {
        final Context c = box.getContext();
        try {
            JSONObject hit = new JSONObject(cache(c).getString(film.key + ":" + source.key, "{}"));
            // IMDb without its chart came from the fallback file: try again sooner.
            boolean complete = hit.has("scores") && (hit.has("bars") || !source.key.equals("imdb"));
            if (System.currentTimeMillis() - hit.optLong("at") < (complete ? 7 * DAY : DAY)) {
                render(film, source, box, hit, null);
                return;
            }
        } catch (Exception ignored) {
        }
        render(film, source, box, null, "Buscando la nota…");
        new Thread(new Runnable() {
            @Override public void run() {
                String id = null;
                JSONObject imdb = null;
                Exception error = null;
                try {
                    id = film.idOn(source);
                    if (source.key.equals("imdb") && id != null) imdb = imdbRating(c, id);
                } catch (Exception e) {
                    error = e;
                }
                final String found = id;
                final JSONObject rating = imdb;
                final boolean failed = error != null;
                MAIN.post(new Runnable() {
                    @Override public void run() {
                        if (source.reader != null && found != null) readFilm(film, source, box, found);
                        // FilmAffinity's own search can still find the film.
                        else if (source.key.equals("filmaffinity")) search(film, source, box);
                        else if (failed) unreadable(film, source, box, found);
                        else done(film, source, box, found, rating);
                    }
                });
            }
        }).start();
    }

    /** IMDb / TMDB id -> { site: id } for every site, through Wikidata. */
    static JSONObject resolve(Film film) throws Exception {
        JSONObject ids = new JSONObject();
        StringBuilder query = new StringBuilder();
        if (!film.imdb.isEmpty()) query.append("{ ?f wdt:P345 \"").append(film.imdb).append("\" }");
        if (!film.tmdb.isEmpty()) {
            if (query.length() > 0) query.append(" UNION ");
            query.append("{ ?f wdt:P4947 \"").append(film.tmdb).append("\" }");
        }
        if (query.length() == 0) return ids;
        query.insert(0, "SELECT DISTINCT * WHERE { { SELECT DISTINCT ?f WHERE { ").append(" } }");
        for (Source s : SOURCES) query.append(" OPTIONAL { ?f wdt:").append(s.property).append(" ?").append(s.key).append(" }");
        query.append(" }");
        HttpURLConnection c = open("https://query.wikidata.org/sparql?format=json&query=" + URLEncoder.encode(query.toString(), "UTF-8"));
        try (InputStream in = c.getInputStream(); Scanner s = new Scanner(in, "UTF-8").useDelimiter("\\A")) {
            JSONArray rows = new JSONObject(s.hasNext() ? s.next() : "{}").getJSONObject("results").getJSONArray("bindings");
            for (int i = 0; i < rows.length(); i++) {
                for (Source source : SOURCES) {
                    JSONObject v = rows.getJSONObject(i).optJSONObject(source.key);
                    if (v != null && !ids.has(source.key)) ids.put(source.key, v.getString("value"));
                }
            }
            return ids;
        } finally {
            c.disconnect();
        }
    }

    private static HttpURLConnection open(String url) throws IOException {
        HttpURLConnection c = (HttpURLConnection) new URL(url).openConnection();
        c.setConnectTimeout(10000);
        c.setReadTimeout(20000);
        c.setRequestProperty("User-Agent", "RatingACiegas/1.3 (Android)");
        return c;
    }

    private static JSONObject imdbRating(Context c, String id) throws Exception {
        try {
            return imdbFromApi(id);
        } catch (Exception e) {
            return imdbFromFile(new File(c.getCacheDir(), "lbxr-imdb.tsv.gz"), id);
        }
    }

    /**
     * Average, votes and chart of one title. Null when it has no rating.
     * IMDb only allows limited, private and non-commercial use of this API.
     */
    static JSONObject imdbFromApi(String id) throws Exception {
        String query = "query ($id: ID!) { title(id: $id) { ratingsSummary { aggregateRating voteCount } "
                + "aggregateRatingsBreakdown { histogram { histogramValues { rating voteCount } } } } }";
        JSONObject body = new JSONObject().put("query", query).put("variables", new JSONObject().put("id", id));
        HttpURLConnection c = open(IMDB_API);
        try {
            c.setDoOutput(true);
            c.setRequestProperty("Content-Type", "application/json");
            c.setRequestProperty("x-imdb-client-name", "blind-rating-for-letterboxd");
            try (OutputStream out = c.getOutputStream()) {
                out.write(body.toString().getBytes("UTF-8"));
            }
            JSONObject title;
            try (InputStream in = c.getInputStream(); Scanner s = new Scanner(in, "UTF-8").useDelimiter("\\A")) {
                title = new JSONObject(s.next()).getJSONObject("data").getJSONObject("title");
            }
            JSONObject summary = title.optJSONObject("ratingsSummary");
            double avg = summary == null ? 0 : summary.optDouble("aggregateRating", 0);
            if (!(avg > 0)) return null;
            JSONObject rating = imdbScore(avg, summary.optInt("voteCount"));
            JSONObject breakdown = title.optJSONObject("aggregateRatingsBreakdown");
            JSONObject histogram = breakdown == null ? null : breakdown.optJSONObject("histogram");
            JSONArray values = histogram == null ? null : histogram.optJSONArray("histogramValues");
            if (values != null && values.length() > 0) {
                int[] votes = new int[10];
                for (int i = 0; i < values.length(); i++) {
                    int score = values.getJSONObject(i).getInt("rating");
                    if (score >= 1 && score <= 10) votes[score - 1] = values.getJSONObject(i).getInt("voteCount");
                }
                JSONArray bars = new JSONArray();
                for (int v : votes) bars.put(v);
                rating.put("bars", bars);
            }
            return rating;
        } finally {
            c.disconnect();
        }
    }

    private static JSONObject imdbScore(double avg, int votes) throws JSONException {
        return new JSONObject().put("scores", new JSONArray().put(new JSONObject().put("value", avg).put("max", 10))).put("votes", votes);
    }

    /** Fallback without a chart. IMDb publishes every rating in one daily file (about 9 MB), which is kept for a week. */
    static synchronized JSONObject imdbFromFile(File file, String id) throws Exception {
        if (System.currentTimeMillis() - file.lastModified() > 7 * DAY) {
            File part = new File(file.getPath() + ".part");
            HttpURLConnection c = open(IMDB_RATINGS);
            try (InputStream in = c.getInputStream(); OutputStream out = new FileOutputStream(part)) {
                byte[] buf = new byte[1 << 16];
                for (int n; (n = in.read(buf)) > 0; ) out.write(buf, 0, n);
                if (!part.renameTo(file)) throw new IOException("rename");
            } catch (IOException e) {
                part.delete();
                if (!file.exists()) throw e; // An old copy is better than nothing.
            } finally {
                c.disconnect();
            }
        }
        try (BufferedReader r = new BufferedReader(new InputStreamReader(
                new GZIPInputStream(new FileInputStream(file), 1 << 16), "UTF-8"), 1 << 16)) {
            String wanted = id + "\t";
            for (String line; (line = r.readLine()) != null; ) {
                if (!line.startsWith(wanted)) continue;
                String[] f = line.split("\t");
                return imdbScore(Double.parseDouble(f[1]), Integer.parseInt(f[2]));
            }
            return null;
        } catch (IOException e) {
            file.delete(); // Damaged: download it again next time.
            throw e;
        }
    }

    private interface Result { void got(String json); }

    private static void readFilm(final Film film, final Source source, final LinearLayout box, final String id) {
        read(box, source.link(film, id), source.reader, new Result() {
            @Override public void got(String json) {
                try {
                    JSONObject r = new JSONObject(json);
                    if (!r.optBoolean("found")) throw new Exception("not a film page");
                    done(film, source, box, id, r);
                } catch (Exception e) {
                    unreadable(film, source, box, id);
                }
            }
        });
    }

    /** Title search, for films Wikidata can't link. Takes a hit only if title and year (±1) agree and it is the only one. */
    private static void search(final Film film, final Source source, final LinearLayout box) {
        String js = "(function(titles,year){"
                + "var n=function(s){return s.normalize('NFD').replace(/[\\u0300-\\u036f]/g,'').toLowerCase().replace(/[^\\p{L}\\p{N}]+/gu,' ').trim()};"
                + "var w=titles.filter(Boolean).map(n),ids={};"
                + "document.querySelectorAll('a[href*=\"/film\"]').forEach(function(a){"
                + "var m=a.href.match(/\\/film(\\d+)\\.html/),t=n(a.title||a.textContent);if(!m||!t||w.indexOf(t)<0)return;"
                + "var c=a.closest('.se-it')||a.closest('.movie-card, li, tr')||a.parentElement;"
                + "var y=c.textContent.match(/(?:19|20)\\d{2}/g)||[];"
                + "if(year&&y.some(function(v){return Math.abs(v-year)<=1}))ids[m[1]]=1});"
                + "var d=location.pathname.match(/\\/film(\\d+)\\.html/);"
                + "return {found:!!document.querySelector('form[action*=\"search.php\"]'),ids:d?[d[1]]:Object.keys(ids)}})("
                + new JSONArray().put(film.title).put(film.original) + "," + film.year + ")";
        read(box, source.link(film, null), js, new Result() {
            @Override public void got(String json) {
                try {
                    JSONObject r = new JSONObject(json);
                    if (!r.optBoolean("found")) throw new Exception("not a results page");
                    JSONArray ids = r.getJSONArray("ids");
                    if (ids.length() == 1) readFilm(film, source, box, ids.getString(0));
                    else done(film, source, box, null, null);
                } catch (Exception e) {
                    unreadable(film, source, box, null);
                }
            }
        });
    }

    /** Loads a page of one of the sites off screen, without anything from other hosts, and runs `js` on it. */
    @SuppressLint("SetJavaScriptEnabled")
    private static void read(LinearLayout box, final String url, final String js, final Result result) {
        final WebView web;
        try {
            web = new WebView(box.getContext());
        } catch (Throwable e) {
            result.got("{}");
            return;
        }
        final boolean[] done = {false};
        final Runnable timeout = new Runnable() {
            @Override public void run() {
                if (done[0]) return;
                done[0] = true;
                web.destroy();
                result.got("{}");
            }
        };
        MAIN.postDelayed(timeout, 25000);
        final String site = Uri.parse(url).getHost().replaceFirst("^www\\.", "");
        web.getSettings().setJavaScriptEnabled(true);
        web.getSettings().setBlockNetworkImage(true);
        // The readers know the desktop pages: ask for them the way Chrome's "Desktop site" does.
        // Without this FilmAffinity redirects to m.filmaffinity.com, whose pages are different.
        web.getSettings().setUserAgentString(desktop(web.getSettings().getUserAgentString()));
        web.setWebViewClient(new WebViewClient() {
            @Override public WebResourceResponse shouldInterceptRequest(WebView v, WebResourceRequest q) {
                String host = q.getUrl().getHost();
                boolean ok = host != null && (host.equals(site) || host.endsWith("." + site));
                return ok ? null : new WebResourceResponse("text/plain", "utf-8", new ByteArrayInputStream(new byte[0]));
            }

            @Override public void onPageFinished(WebView v, String finished) {
                if (done[0]) return;
                v.evaluateJavascript(js, new android.webkit.ValueCallback<String>() {
                    @Override public void onReceiveValue(String json) {
                        if (done[0]) return;
                        done[0] = true;
                        MAIN.removeCallbacks(timeout);
                        web.destroy();
                        result.got(json == null ? "{}" : json);
                    }
                });
            }
        });
        web.loadUrl(url);
    }

    static String desktop(String userAgent) {
        return userAgent.replace(" Mobile ", " ");
    }

    private static SharedPreferences cache(Context c) {
        return c.getSharedPreferences("lbxr_ratings", Context.MODE_PRIVATE);
    }

    /** Remembers and shows an answer; `rating` is null when the site has none for the film. */
    private static void done(Film film, Source source, LinearLayout box, String id, JSONObject rating) {
        JSONObject data = new JSONObject();
        try {
            data.put("at", System.currentTimeMillis()).put("id", id);
            JSONArray scores = rating == null ? null : rating.optJSONArray("scores");
            if (scores != null && scores.length() > 0) {
                data.put("scores", scores).put("votes", rating.optInt("votes"));
                JSONArray bars = rating.optJSONArray("bars");
                if (bars != null && bars.length() == 10) data.put("bars", bars);
            }
        } catch (JSONException ignored) {
        }
        SharedPreferences cache = cache(box.getContext());
        SharedPreferences.Editor e = cache.edit();
        if (cache.getAll().size() > 600) e.clear();
        e.putString(film.key + ":" + source.key, data.toString()).apply();
        render(film, source, box, data, null);
    }

    private static void unreadable(Film film, Source source, LinearLayout box, String id) {
        JSONObject data = new JSONObject();
        try { data.put("id", id); } catch (JSONException ignored) { }
        render(film, source, box, data, "No se pudo leer " + source.name + ". Tócalo para abrirla.");
    }

    // ---- Drawing ----

    private static void render(Film film, Source source, LinearLayout box, JSONObject data, String note) {
        try {
            draw(film, source, box, data, note);
        } catch (Throwable e) {
            box.removeAllViews(); // Never break the app's own page.
        }
    }

    private static void draw(Film film, Source source, LinearLayout box, JSONObject data, String note) {
        final Context c = box.getContext();
        box.removeAllViews();
        final String url = source.link(film, data == null ? null : data.optString("id"));
        View.OnClickListener open = new View.OnClickListener() {
            @Override public void onClick(View v) {
                try {
                    c.startActivity(new Intent(Intent.ACTION_VIEW, Uri.parse(url)).addFlags(Intent.FLAG_ACTIVITY_NEW_TASK));
                } catch (Exception ignored) {
                }
            }
        };

        TextView label = badge(c, source.name, source.badge, source.badgeText);
        JSONArray scores = note != null || data == null ? null : data.optJSONArray("scores");
        // With a rating, only the label opens the site: pressing the rest switches the scale.
        label.setOnClickListener(open);
        box.setOnClickListener(scores != null ? null : open);
        box.setClickable(scores == null);
        LinearLayout.LayoutParams above = new LinearLayout.LayoutParams(-2, -2);
        above.setMargins(0, 0, 0, dp(c, 8));
        if (scores == null) {
            box.addView(label, above);
            box.addView(text(c, note != null ? note : "Sin nota en " + source.name + ".", 0xff99aabb, 14, REGULAR));
            return;
        }

        List<ScoreText> shown = new ArrayList<>();
        LinearLayout body;
        if (scores.optJSONObject(0).has("label")) {
            body = column(c);
            // As wide as the longest label, so the bars of every site start at the same point.
            TextView longest = text(c, "Popcornmeter", 0, 14, REGULAR);
            int labels = (int) longest.getPaint().measureText("Popcornmeter") + dp(c, 12);
            for (int i = 0; i < scores.length(); i++) {
                JSONObject s = scores.optJSONObject(i);
                LinearLayout r = row(c);
                r.setGravity(Gravity.CENTER_VERTICAL);
                if (i > 0) r.setPadding(0, dp(c, 6), 0, 0);
                r.addView(text(c, s.optString("label"), 0xff99aabb, 14, REGULAR), new LinearLayout.LayoutParams(labels, -2));
                r.addView(track(c, s), new LinearLayout.LayoutParams(0, dp(c, 8), 1f));
                ScoreText t = new ScoreText(c, s);
                t.view.setGravity(Gravity.END);
                LinearLayout.LayoutParams tl = new LinearLayout.LayoutParams(scoreWidth(c), -2);
                tl.setMarginStart(dp(c, 8));
                r.addView(t.view, tl);
                shown.add(t);
                body.addView(r);
            }
            box.addView(label, above);
            box.addView(body);
        } else {
            body = row(c);
            body.setGravity(Gravity.BOTTOM);
            // Same measures as Letterboxd's own row, so both charts line up (layout/fragment_film_ratings.xml).
            Drawable star = letterboxdStar(box);
            body.addView(stars(c, star, source.star, 1));
            JSONArray bars = data.optJSONArray("bars");
            LinearLayout score = column(c);
            ScoreText t = new ScoreText(c, scores.optJSONObject(0));
            t.view.setGravity(Gravity.CENTER_HORIZONTAL);
            t.view.setIncludeFontPadding(true);
            t.view.setLineHeight(sp(c, 24));
            t.view.setPadding(0, dp(c, 4), 0, dp(c, 4));
            score.addView(t.view, new LinearLayout.LayoutParams(-1, -2));
            TextView count = votesText(c);
            if (data.optInt("votes") > 0) count.setText(votes(data.optInt("votes")));
            score.addView(count);
            LinearLayout.LayoutParams sl = new LinearLayout.LayoutParams(-2, -2);
            sl.gravity = Gravity.CENTER_HORIZONTAL;
            sl.setMargins(0, dp(c, 4), 0, 0);
            score.addView(stars(c, star, source.star, 5), sl);
            score.measure(0, 0);
            int height = score.getMeasuredHeight();
            LinearLayout.LayoutParams cl = new LinearLayout.LayoutParams(0, bars != null ? height : dp(c, 8), 1f);
            cl.setMargins(dp(c, 8), 0, dp(c, 8), bars != null ? 0 : dp(c, 2));
            body.addView(bars != null ? chart(c, bars, height) : track(c, scores.optJSONObject(0)), cl);
            body.addView(score, new LinearLayout.LayoutParams(scoreWidth(c), -2));
            shown.add(t);
            // The label goes over the lowest scores, whose bars are usually short.
            FrameLayout under = new FrameLayout(c);
            if (bars != null) body.setPadding(0, headroom(box, label, bars), 0, 0);
            under.addView(body);
            under.addView(label, new FrameLayout.LayoutParams(-2, -2));
            box.addView(under);
        }
        pressForStars(body, shown);
        if (source.key.equals("imdb") && !data.has("bars")) {
            // The wording IMDb asks for with its public ratings file, which is where a score without chart comes from.
            TextView notice = text(c, "Information courtesy of IMDb (https://www.imdb.com). Used with permission.", 0xff556677, 10, REGULAR);
            notice.setPadding(0, dp(c, 8), 0, 0);
            box.addView(notice);
        }
    }

    private static TextView badge(Context c, String name, int color, int textColor) {
        TextView t = text(c, name, textColor, 11, SEMIBOLD);
        t.setBackground(rounded(color, dp(c, 3)));
        t.setPadding(dp(c, 6), dp(c, 2), dp(c, 6), dp(c, 2));
        return t;
    }

    /** A thin, soft line in the site's color around all of its data. */
    private static GradientDrawable outline(Context c, int color) {
        GradientDrawable d = rounded(0, dp(c, 8));
        d.setStroke(dp(c, 1), (color & 0xffffff) | 0x73000000);
        return d;
    }

    private static TextView votesText(Context c) {
        TextView t = text(c, "", 0xff667788, 10, REGULAR);
        t.setGravity(Gravity.CENTER_HORIZONTAL);
        t.setMaxLines(1);
        t.setLayoutParams(new LinearLayout.LayoutParams(-1, -2));
        return t;
    }

    private static String votes(long n) {
        return NumberFormat.getIntegerInstance(ES).format(n) + " votos";
    }

    /** Room for the longest vote count, the same in every block so all the charts line up. */
    private static int scoreWidth(Context c) {
        return Math.max(5 * sp(c, STAR), (int) votesText(c).getPaint().measureText(votes(8888888)) + 2);
    }

    /** How much a chart has to go down so that no bar reaches the label drawn over its left side. */
    private static int headroom(View box, View label, JSONArray bars) {
        Context c = box.getContext();
        int width = box.getWidth() > 0 ? box.getWidth() : c.getResources().getDisplayMetrics().widthPixels - dp(c, 32);
        int left = sp(c, STAR) + dp(c, 8);
        float bar = (width - 2 * dp(c, PAD) - left - dp(c, 8) - scoreWidth(c)) / 10f;
        label.measure(0, 0);
        TextView line = votesText(c);
        line.measure(0, 0);
        int height = sp(c, 24) + dp(c, 12) + sp(c, STAR) + line.getMeasuredHeight();
        double max = 0, under = 0;
        for (int i = 0; i < bars.length(); i++) {
            max = Math.max(max, bars.optDouble(i, 0));
            if (left + i * bar < label.getMeasuredWidth() + dp(c, 4)) under = Math.max(under, bars.optDouble(i, 0));
        }
        if (max <= 0) return 0;
        return Math.max(0, (int) (height * under / max) + label.getMeasuredHeight() + dp(c, 4) - height);
    }

    /** The star icon Letterboxd draws at the start of its own chart, or null. */
    private static Drawable letterboxdStar(View box) {
        try {
            Context c = box.getContext();
            View icon = box.getRootView().findViewById(id(c, "oneStarRating"));
            return ((ImageView) icon).getDrawable();
        } catch (Exception e) {
            return null;
        }
    }

    private static LinearLayout stars(Context c, Drawable star, int color, int count) {
        LinearLayout stars = row(c);
        int size = sp(c, STAR);
        for (int i = 0; i < count; i++) {
            View v;
            if (star != null && star.getConstantState() != null) {
                ImageView icon = new ImageView(c);
                icon.setImageDrawable(star.getConstantState().newDrawable(c.getResources()).mutate());
                icon.setColorFilter(color); // Letterboxd tints it green the same way, and the copy keeps that.
                v = icon;
            } else {
                TextView t = text(c, "★", color, 9, REGULAR);
                t.setGravity(Gravity.CENTER);
                v = t;
            }
            stars.addView(v, new LinearLayout.LayoutParams(size, size));
        }
        return stars;
    }

    private static LinearLayout chart(Context c, JSONArray bars, int height) {
        LinearLayout chart = row(c);
        chart.setGravity(Gravity.BOTTOM);
        double max = 1;
        for (int i = 0; i < bars.length(); i++) max = Math.max(max, bars.optDouble(i, 0));
        for (int i = 0; i < bars.length(); i++) {
            View bar = new View(c);
            bar.setBackgroundColor(0xff445566);
            LinearLayout.LayoutParams bl = new LinearLayout.LayoutParams(
                    0, Math.max(1, (int) (height * bars.optDouble(i, 0) / max)), 1f);
            if (i > 0) bl.setMarginStart(dp(c, 1));
            chart.addView(bar, bl);
        }
        return chart;
    }

    /** A horizontal bar, for sites that don't publish how votes are spread. */
    private static LinearLayout track(Context c, JSONObject score) {
        LinearLayout track = row(c);
        track.setBackground(rounded(0xff2c3440, dp(c, 2)));
        View done = new View(c);
        done.setBackground(rounded(0xff556677, dp(c, 2)));
        float part = (float) (score.optDouble("value") / score.optDouble("max"));
        track.addView(done, new LinearLayout.LayoutParams(0, -1, part));
        track.addView(new View(c), new LinearLayout.LayoutParams(0, -1, 1 - part));
        return track;
    }

    /** A score in the site's own scale that can switch to Letterboxd's, as "3,5/5". */
    private static final class ScoreText {
        final TextView view;
        private final String own;
        private final SpannableString of5;

        ScoreText(Context c, JSONObject score) {
            double value = score.optDouble("value"), max = score.optDouble("max");
            NumberFormat f = NumberFormat.getNumberInstance(ES);
            f.setMaximumFractionDigits(2);
            f.setMinimumFractionDigits(max == 10 ? 1 : 0);
            own = f.format(value) + (score.optBoolean("percent") ? "%" : "");
            f.setMinimumFractionDigits(1);
            of5 = new SpannableString(f.format(value / max * 5) + "/5");
            of5.setSpan(new RelativeSizeSpan(0.6f), of5.length() - 2, of5.length(), 0);
            view = text(c, "", 0xff99aabb, 18, EXTRA_LIGHT);
            view.setMaxLines(1);
            show(false);
        }

        void show(boolean stars) {
            view.setText(stars ? of5 : own);
            view.setTextColor(stars ? 0xffddeeff : 0xff99aabb);
        }
    }

    /** Shows the scores out of 5 while the block is pressed, and for a moment after. */
    @SuppressLint("ClickableViewAccessibility")
    private static void pressForStars(View body, final List<ScoreText> scores) {
        final Runnable back = new Runnable() {
            @Override public void run() { for (ScoreText s : scores) s.show(false); }
        };
        body.setOnTouchListener(new View.OnTouchListener() {
            @Override public boolean onTouch(View v, MotionEvent e) {
                if (e.getActionMasked() == MotionEvent.ACTION_DOWN) {
                    MAIN.removeCallbacks(back);
                    for (ScoreText s : scores) s.show(true);
                } else if (e.getActionMasked() == MotionEvent.ACTION_UP) {
                    MAIN.postDelayed(back, 1200);
                } else if (e.getActionMasked() == MotionEvent.ACTION_CANCEL) {
                    back.run();
                }
                return true;
            }
        });
    }

    private static GradientDrawable rounded(int color, float radius) {
        GradientDrawable d = new GradientDrawable();
        d.setColor(color);
        d.setCornerRadius(radius);
        return d;
    }

    private static LinearLayout column(Context c) {
        LinearLayout l = new LinearLayout(c);
        l.setOrientation(LinearLayout.VERTICAL);
        return l;
    }

    private static LinearLayout row(Context c) {
        LinearLayout l = new LinearLayout(c);
        l.setOrientation(LinearLayout.HORIZONTAL);
        return l;
    }

    private static TextView text(Context c, String s, int color, float sp, String font) {
        TextView t = new TextView(c);
        t.setText(s);
        t.setTextColor(color);
        t.setTextSize(sp);
        t.setTypeface(font(c, font));
        t.setIncludeFontPadding(false);
        return t;
    }

    private static int id(Context c, String name) {
        return c.getResources().getIdentifier(name, "id", c.getPackageName());
    }

    /** One of Letterboxd's own fonts, or the closest system one. */
    private static Typeface font(Context c, String name) {
        try {
            return c.getResources().getFont(c.getResources().getIdentifier(name, "font", c.getPackageName()));
        } catch (Exception e) {
            if (name.equals(SEMIBOLD)) return Typeface.DEFAULT_BOLD;
            return Typeface.create(name.equals(EXTRA_LIGHT) ? "sans-serif-light" : "sans-serif", Typeface.NORMAL);
        }
    }

    private static int sp(Context c, float v) {
        return (int) (TypedValue.applyDimension(TypedValue.COMPLEX_UNIT_SP, v, c.getResources().getDisplayMetrics()) + 0.5f);
    }

    private static int dp(Context c, float v) {
        return (int) (v * c.getResources().getDisplayMetrics().density + 0.5f);
    }

    private static Object call(Object target, String method) throws Exception {
        if (target == null) return null;
        java.lang.reflect.Method m = target.getClass().getMethod(method);
        m.setAccessible(true);
        return m.invoke(target);
    }
}
