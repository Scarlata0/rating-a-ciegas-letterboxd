package com.scarlata.blind;

import android.annotation.SuppressLint;
import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
import android.net.Uri;
import android.os.Handler;
import android.os.Looper;
import android.text.SpannableString;
import android.text.style.RelativeSizeSpan;
import android.view.Gravity;
import android.view.MotionEvent;
import android.view.View;
import android.webkit.WebResourceRequest;
import android.webkit.WebResourceResponse;
import android.webkit.WebView;
import android.webkit.WebViewClient;
import android.widget.LinearLayout;
import android.widget.TextView;

import org.json.JSONArray;
import org.json.JSONObject;

import java.io.ByteArrayInputStream;
import java.io.InputStream;
import java.net.HttpURLConnection;
import java.net.URL;
import java.net.URLEncoder;
import java.text.NumberFormat;
import java.util.List;
import java.util.Locale;
import java.util.Scanner;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/**
 * FilmAffinity block (average, votes and 1-10 chart) shown under Letterboxd's own rating once that
 * is visible. Nothing is requested while the rating is hidden.
 *
 * Source of android/smali/com/scarlata/blind/FilmAffinity*.smali: run android/build-smali.sh after
 * editing. The app's own classes are reached by reflection, so any mismatch just hides the block.
 */
public final class FilmAffinity {
    private static final String TAG = "lbxr-fa";
    private static final String FA = "https://www.filmaffinity.com/es/";
    private static final long DAY = 86400000L;
    private static final Handler MAIN = new Handler(Looper.getMainLooper());

    /** Reads the film page. The chart values are in an inline script, for scores 10 down to 1. */
    static final String READ_FILM = "(function(){"
            + "var a=document.querySelector('#movie-rat-avg');"
            + "var c=document.querySelector('#rat-avg-container [itemprop=ratingCount]');"
            + "var m=document.documentElement.innerHTML.match(/RatingBars\\([^\\[\\]]*\\[([\\d.,\\s]+)\\]/);"
            + "return {found:!!document.querySelector('#main-title'),"
            + "avg:a?a.getAttribute('content'):null,votes:c?c.getAttribute('content'):null,"
            + "bars:m?m[1].split(',').map(Number).reverse():null}})()";

    private FilmAffinity() {}

    /** Called by Blind every time the rating is shown. Safe to call repeatedly. */
    public static void attach(Object fragment, LinearLayout root) {
        try {
            if (root.findViewWithTag(TAG) != null) return;
            LinearLayout box = new LinearLayout(root.getContext());
            box.setTag(TAG);
            box.setOrientation(LinearLayout.VERTICAL);
            int side = dp(root.getContext(), 16);
            LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(-1, -2);
            lp.setMargins(side, dp(root.getContext(), 14), side, dp(root.getContext(), 4));
            root.addView(box, lp);
            waitForFilm(fragment, box, 0);
        } catch (Throwable ignored) {
            // Never break the app's own page.
        }
    }

    private static void waitForFilm(final Object fragment, final LinearLayout box, final int tries) {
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
                start(new Film(film), box);
                return;
            }
        } catch (Throwable e) {
            return;
        }
        if (tries < 20) {
            MAIN.postDelayed(new Runnable() {
                @Override public void run() { waitForFilm(fragment, box, tries + 1); }
            }, 500);
        }
    }

    static final class Film {
        String key = "", imdb = "", tmdb = "", title = "", original = "";
        int year;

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
    }

    private static void start(final Film film, final LinearLayout box) {
        final SharedPreferences cache = box.getContext().getSharedPreferences("lbxr_fa", Context.MODE_PRIVATE);
        try {
            JSONObject hit = new JSONObject(cache.getString(film.key, "{}"));
            if (System.currentTimeMillis() - hit.optLong("at") < (hit.has("avg") ? 7 * DAY : DAY)) {
                render(film, box, hit, null);
                return;
            }
        } catch (Exception ignored) {
        }
        render(film, box, null, "Buscando la nota…");
        new Thread(new Runnable() {
            @Override public void run() {
                String id = null;
                try { id = resolve(film); } catch (Exception ignored) { }
                final String found = id;
                MAIN.post(new Runnable() {
                    @Override public void run() {
                        if (found != null) loadFilm(film, box, cache, found);
                        else search(film, box, cache);
                    }
                });
            }
        }).start();
    }

    /** IMDb / TMDB id -> FilmAffinity id, through Wikidata. */
    static String resolve(Film film) throws Exception {
        StringBuilder by = new StringBuilder();
        if (!film.imdb.isEmpty()) by.append("{ ?f wdt:P345 \"").append(film.imdb).append("\" }");
        if (!film.tmdb.isEmpty()) {
            if (by.length() > 0) by.append(" UNION ");
            by.append("{ ?f wdt:P4947 \"").append(film.tmdb).append("\" }");
        }
        if (by.length() == 0) return null;
        String query = "SELECT DISTINCT ?id WHERE { " + by + " ?f wdt:P480 ?id }";
        HttpURLConnection c = (HttpURLConnection) new URL(
                "https://query.wikidata.org/sparql?format=json&query=" + URLEncoder.encode(query, "UTF-8")).openConnection();
        c.setConnectTimeout(10000);
        c.setReadTimeout(15000);
        c.setRequestProperty("Accept", "application/sparql-results+json");
        c.setRequestProperty("User-Agent", "RatingACiegas/1.2 (Android)");
        try (InputStream in = c.getInputStream(); Scanner s = new Scanner(in, "UTF-8").useDelimiter("\\A")) {
            JSONArray rows = new JSONObject(s.hasNext() ? s.next() : "{}").getJSONObject("results").getJSONArray("bindings");
            if (rows.length() == 0) return null;
            String id = rows.getJSONObject(0).getJSONObject("id").getString("value");
            return id.matches("\\d+") ? id : null;
        } finally {
            c.disconnect();
        }
    }

    private interface Result { void got(String url, String json); }

    private static void loadFilm(final Film film, final LinearLayout box, final SharedPreferences cache, final String id) {
        read(box, FA + "film" + id + ".html", READ_FILM, new Result() {
            @Override public void got(String url, String json) {
                try {
                    JSONObject r = new JSONObject(json);
                    if (!r.optBoolean("found")) throw new Exception("not a film page");
                    JSONObject data = new JSONObject().put("id", id);
                    double avg = r.isNull("avg") ? 0 : Double.parseDouble(r.getString("avg").replace(',', '.'));
                    if (avg > 0) data.put("avg", avg).put("votes", r.optInt("votes"));
                    if (!r.isNull("bars") && r.getJSONArray("bars").length() == 10) data.put("bars", r.getJSONArray("bars"));
                    save(cache, film, data);
                    render(film, box, data, null);
                } catch (Exception e) {
                    render(film, box, idOnly(id), "No se pudo leer FilmAffinity. Tócalo para abrirla.");
                }
            }
        });
    }

    /** Title search, for films Wikidata can't link. Takes a hit only if title and year (±1) agree and it is the only one. */
    private static void search(final Film film, final LinearLayout box, final SharedPreferences cache) {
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
        read(box, searchUrl(film), js, new Result() {
            @Override public void got(String url, String json) {
                try {
                    JSONObject r = new JSONObject(json);
                    if (!r.optBoolean("found")) throw new Exception("not a results page");
                    JSONArray ids = r.getJSONArray("ids");
                    if (ids.length() == 1) {
                        loadFilm(film, box, cache, ids.getString(0));
                        return;
                    }
                    JSONObject none = new JSONObject();
                    save(cache, film, none);
                    render(film, box, none, null);
                } catch (Exception e) {
                    render(film, box, null, "No se pudo leer FilmAffinity. Tócalo para abrirla.");
                }
            }
        });
    }

    /** Opens a FilmAffinity page in an off-screen WebView, without pictures, ads or any other site, and runs `js` on it. */
    @SuppressLint("SetJavaScriptEnabled")
    private static void read(LinearLayout box, String url, final String js, final Result result) {
        final WebView web;
        try {
            web = new WebView(box.getContext());
        } catch (Throwable e) {
            result.got(url, "{}");
            return;
        }
        final boolean[] done = {false};
        final Runnable timeout = new Runnable() {
            @Override public void run() {
                if (done[0]) return;
                done[0] = true;
                web.destroy();
                result.got("", "{}");
            }
        };
        MAIN.postDelayed(timeout, 25000);
        web.getSettings().setJavaScriptEnabled(true);
        web.getSettings().setBlockNetworkImage(true);
        web.setWebViewClient(new WebViewClient() {
            @Override public WebResourceResponse shouldInterceptRequest(WebView v, WebResourceRequest q) {
                String host = q.getUrl().getHost();
                boolean ok = host != null && (host.equals("filmaffinity.com") || host.endsWith(".filmaffinity.com"));
                return ok ? null : new WebResourceResponse("text/plain", "utf-8", new ByteArrayInputStream(new byte[0]));
            }

            @Override public void onPageFinished(WebView v, final String finished) {
                if (done[0]) return;
                v.evaluateJavascript(js, new android.webkit.ValueCallback<String>() {
                    @Override public void onReceiveValue(String json) {
                        if (done[0]) return;
                        done[0] = true;
                        MAIN.removeCallbacks(timeout);
                        web.destroy();
                        result.got(finished, json == null ? "{}" : json);
                    }
                });
            }
        });
        web.loadUrl(url);
    }

    private static void save(SharedPreferences cache, Film film, JSONObject data) throws Exception {
        data.put("at", System.currentTimeMillis());
        SharedPreferences.Editor e = cache.edit();
        if (cache.getAll().size() > 300) e.clear();
        e.putString(film.key, data.toString()).apply();
    }

    private static JSONObject idOnly(String id) {
        try { return new JSONObject().put("id", id); } catch (Exception e) { return null; }
    }

    private static String searchUrl(Film film) {
        return FA + "search.php?stype=title&stext=" + Uri.encode(film.title);
    }

    // ---- Drawing ----

    private static void render(Film film, LinearLayout box, JSONObject data, String note) {
        final Context c = box.getContext();
        box.removeAllViews();
        final String url = data != null && data.has("id") ? FA + "film" + data.optString("id") + ".html" : searchUrl(film);
        View.OnClickListener open = new View.OnClickListener() {
            @Override public void onClick(View v) {
                try {
                    c.startActivity(new Intent(Intent.ACTION_VIEW, Uri.parse(url)).addFlags(Intent.FLAG_ACTIVITY_NEW_TASK));
                } catch (Exception ignored) {
                }
            }
        };

        LinearLayout header = row(c);
        header.setGravity(Gravity.CENTER_VERTICAL);
        TextView name = text(c, "FilmAffinity", 0xffffffff, 11);
        name.setTypeface(Typeface.DEFAULT_BOLD);
        GradientDrawable badge = new GradientDrawable();
        badge.setColor(0xff4682b4);
        badge.setCornerRadius(dp(c, 3));
        name.setBackground(badge);
        name.setPadding(dp(c, 6), dp(c, 2), dp(c, 6), dp(c, 2));
        header.addView(name);
        header.addView(new View(c), new LinearLayout.LayoutParams(0, 1, 1f));
        boolean rated = note == null && data != null && data.has("avg");
        if (rated && data.optInt("votes") > 0) {
            header.addView(text(c, NumberFormat.getIntegerInstance(new Locale("es")).format(data.optInt("votes")) + " votos", 0xff667788, 11));
        }
        box.addView(header);
        View line = new View(c);
        line.setBackgroundColor(0xff445566);
        LinearLayout.LayoutParams ll = new LinearLayout.LayoutParams(-1, Math.max(1, dp(c, 0.5f)));
        ll.setMargins(0, dp(c, 5), 0, dp(c, 10));
        box.addView(line, ll);

        // With a rating, only the header opens FilmAffinity: pressing the chart switches the scale.
        header.setOnClickListener(open);
        box.setOnClickListener(rated ? null : open);
        box.setClickable(!rated);
        if (!rated) {
            box.addView(text(c, note != null ? note : "Sin nota en FilmAffinity.", 0xff99aabb, 13));
            return;
        }

        LinearLayout body = row(c);
        body.setGravity(Gravity.BOTTOM);
        JSONArray bars = data.optJSONArray("bars");
        if (bars != null) {
            body.addView(text(c, "★", 0xff5fa8e0, 11));
            LinearLayout chart = row(c);
            chart.setGravity(Gravity.BOTTOM);
            int height = dp(c, 56);
            double max = 1;
            for (int i = 0; i < bars.length(); i++) max = Math.max(max, bars.optDouble(i, 0));
            for (int i = 0; i < bars.length(); i++) {
                View bar = new View(c);
                GradientDrawable d = new GradientDrawable();
                d.setColor(0xff445566);
                float r = dp(c, 2);
                d.setCornerRadii(new float[]{r, r, r, r, 0, 0, 0, 0});
                bar.setBackground(d);
                LinearLayout.LayoutParams bl = new LinearLayout.LayoutParams(
                        0, Math.max(dp(c, 1), (int) (height * bars.optDouble(i, 0) / max)), 1f);
                bl.setMarginEnd(dp(c, 1));
                chart.addView(bar, bl);
            }
            LinearLayout.LayoutParams cl = new LinearLayout.LayoutParams(0, height, 1f);
            cl.setMargins(dp(c, 5), 0, dp(c, 5), 0);
            body.addView(chart, cl);
        }
        LinearLayout score = new LinearLayout(c);
        score.setOrientation(LinearLayout.VERTICAL);
        score.setGravity(Gravity.CENTER_HORIZONTAL);
        final TextView avg = text(c, "", 0xff99aabb, 28);
        avg.setGravity(Gravity.CENTER_HORIZONTAL);
        avg.setMaxLines(1);
        avg.setTypeface(Typeface.create("sans-serif-light", Typeface.NORMAL));
        score.addView(avg);
        score.addView(text(c, "★★★★★", 0xff5fa8e0, 11));
        body.addView(score);
        box.addView(body);
        pressForStars(body, avg, data.optDouble("avg"));
    }

    /** Shows the score out of 10; while the chart is pressed, and a moment after, out of 5 as "3,5/5". */
    @SuppressLint("ClickableViewAccessibility")
    private static void pressForStars(View body, final TextView avg, double score) {
        NumberFormat f = NumberFormat.getNumberInstance(new Locale("es"));
        f.setMinimumFractionDigits(1);
        f.setMaximumFractionDigits(2);
        final String of10 = f.format(score);
        final SpannableString of5 = new SpannableString(f.format(score / 2) + "/5");
        of5.setSpan(new RelativeSizeSpan(0.6f), of5.length() - 2, of5.length(), 0);
        // Wide enough for both, so the chart doesn't move.
        avg.setText(of5);
        avg.measure(0, 0);
        avg.setMinWidth(avg.getMeasuredWidth());
        avg.setText(of10);
        final Runnable back = new Runnable() {
            @Override public void run() {
                avg.setText(of10);
                avg.setTextColor(0xff99aabb);
            }
        };
        body.setOnTouchListener(new View.OnTouchListener() {
            @Override public boolean onTouch(View v, MotionEvent e) {
                if (e.getActionMasked() == MotionEvent.ACTION_DOWN) {
                    MAIN.removeCallbacks(back);
                    avg.setText(of5);
                    avg.setTextColor(0xffddeeff);
                } else if (e.getActionMasked() == MotionEvent.ACTION_UP) {
                    MAIN.postDelayed(back, 1200);
                } else if (e.getActionMasked() == MotionEvent.ACTION_CANCEL) {
                    back.run();
                }
                return true;
            }
        });
    }

    private static LinearLayout row(Context c) {
        LinearLayout l = new LinearLayout(c);
        l.setOrientation(LinearLayout.HORIZONTAL);
        return l;
    }

    private static TextView text(Context c, String s, int color, float sp) {
        TextView t = new TextView(c);
        t.setText(s);
        t.setTextColor(color);
        t.setTextSize(sp);
        t.setIncludeFontPadding(false);
        return t;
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
