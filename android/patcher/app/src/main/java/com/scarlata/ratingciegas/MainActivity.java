package com.scarlata.ratingciegas;

import android.app.Activity;
import android.app.PendingIntent;
import android.content.Intent;
import android.content.pm.ApplicationInfo;
import android.content.pm.PackageInstaller;
import android.content.pm.PackageManager;
import android.graphics.Color;
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
import android.net.Uri;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.provider.Settings;
import android.security.keystore.KeyGenParameterSpec;
import android.security.keystore.KeyProperties;
import android.view.Gravity;
import android.view.View;
import android.widget.Button;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;

import com.android.apksig.ApkSigner;
import com.scarlata.ratingciegas.core.Patcher;

import java.io.*;
import java.security.KeyPairGenerator;
import java.security.KeyStore;
import java.security.PrivateKey;
import java.security.cert.X509Certificate;
import java.util.*;

/**
 * Patches the Letterboxd app installed on this phone:
 * reads its APKs, injects the "Rating a ciegas" box, signs the result with a key kept in the
 * Android Keystore, asks to uninstall the installed app, installs the patched one and finally
 * offers to uninstall itself. If the installed app was patched by this same patcher, its key is the
 * same, so it's updated in place and the session is kept. Every install/uninstall step needs the user's confirmation.
 */
public class MainActivity extends Activity {
    static final String LBX = "com.letterboxd.letterboxd";
    static final String KEY_ALIAS = "rating-a-ciegas";
    static final String ACTION_INSTALL_STATUS = "com.scarlata.ratingciegas.INSTALL_STATUS";

    enum Step { START, PATCHING, READY_TO_UNINSTALL, WAITING_UNINSTALL, READY_TO_INSTALL, INSTALLING, DONE }

    Step step = Step.START;
    TextView status, log;
    Button action;
    final Handler ui = new Handler(Looper.getMainLooper());

    File signedDir() { return new File(getFilesDir(), "signed"); }

    @Override
    protected void onCreate(Bundle b) {
        super.onCreate(b);
        int pad = dp(20);
        LinearLayout root = new LinearLayout(this);
        root.setOrientation(LinearLayout.VERTICAL);
        root.setPadding(pad, pad * 2, pad, pad);
        root.setBackgroundColor(0xff14181c);

        TextView title = new TextView(this);
        title.setText("Rating a ciegas");
        title.setTextColor(0xffffffff);
        title.setTextSize(24);
        title.setTypeface(Typeface.DEFAULT_BOLD);
        root.addView(title);

        TextView sub = new TextView(this);
        sub.setText("Parchea la app de Letterboxd de este móvil para que la nota media quede oculta hasta que veas la película.");
        sub.setTextColor(0xff99aabb);
        sub.setTextSize(15);
        sub.setPadding(0, dp(8), 0, dp(20));
        root.addView(sub);

        status = new TextView(this);
        status.setTextColor(0xffddeeff);
        status.setTextSize(16);
        status.setPadding(0, 0, 0, dp(16));
        root.addView(status);

        action = new Button(this);
        action.setAllCaps(false);
        action.setTextColor(Color.WHITE);
        action.setTypeface(Typeface.DEFAULT_BOLD);
        GradientDrawable g = new GradientDrawable();
        g.setColor(0xff00ac1c);
        g.setCornerRadius(dp(4));
        action.setBackground(g);
        action.setOnClickListener(v -> onAction());
        root.addView(action, new LinearLayout.LayoutParams(-1, dp(52)));

        log = new TextView(this);
        log.setTextColor(0xff667788);
        log.setTextSize(12);
        log.setTypeface(Typeface.MONOSPACE);
        log.setPadding(0, dp(20), 0, 0);
        ScrollView sv = new ScrollView(this);
        sv.addView(log);
        root.addView(sv, new LinearLayout.LayoutParams(-1, 0, 1f));

        setContentView(root);
        if (b != null) step = Step.values()[b.getInt("step", 0)];
        handleInstallIntent(getIntent());
        refresh();
    }

    @Override
    protected void onSaveInstanceState(Bundle out) {
        super.onSaveInstanceState(out);
        out.putInt("step", step.ordinal());
    }

    @Override
    protected void onResume() {
        super.onResume();
        if (step == Step.WAITING_UNINSTALL && !isInstalled(LBX)) step = Step.READY_TO_INSTALL;
        refresh();
    }

    @Override
    protected void onNewIntent(Intent intent) {
        super.onNewIntent(intent);
        handleInstallIntent(intent);
    }

    void refresh() {
        boolean haveSigned = new File(signedDir(), "base.apk").exists();
        if (step == Step.START && haveSigned) step = afterPatching();
        switch (step) {
            case START:
                if (!isInstalled(LBX)) {
                    show("No encuentro Letterboxd. Instálala desde Google Play y vuelve aquí.", "Abrir Google Play", true);
                } else {
                    show("Letterboxd está instalada. El parche tarda menos de un minuto y necesita unos 400 MB libres.", "Parchear Letterboxd", true);
                }
                break;
            case PATCHING:
                show("Parcheando…", "Parcheando…", false);
                break;
            case READY_TO_UNINSTALL:
            case WAITING_UNINSTALL:
                show("Parche listo. La versión nueva va firmada con otra clave, así que primero hay que desinstalar la Letterboxd actual (tendrás que volver a iniciar sesión).",
                        "Desinstalar la actual", true);
                break;
            case READY_TO_INSTALL:
                show("Ahora instala la versión parcheada. Si Android lo pide, permite instalar apps desde aquí.", "Instalar Letterboxd parcheada", true);
                break;
            case INSTALLING:
                show("Instalando…", "Instalando…", false);
                break;
            case DONE:
                show("Listo. Abre Letterboxd e inicia sesión. Para que no se pierda el parche, desactiva las actualizaciones automáticas de Letterboxd en Google Play.\n\nSi conservas esta app, la próxima vez que parchees no tendrás que desinstalar Letterboxd ni volver a iniciar sesión.",
                        "Borrar esta app", true);
                break;
        }
    }

    void show(String msg, String button, boolean enabled) {
        status.setText(msg);
        action.setText(button);
        action.setEnabled(enabled);
        action.setAlpha(enabled ? 1f : 0.5f);
    }

    void onAction() {
        switch (step) {
            case START:
                if (!isInstalled(LBX)) {
                    startActivity(new Intent(Intent.ACTION_VIEW, Uri.parse("market://details?id=" + LBX)));
                } else {
                    startPatch();
                }
                break;
            case READY_TO_UNINSTALL:
            case WAITING_UNINSTALL:
                step = Step.WAITING_UNINSTALL;
                startActivity(new Intent(Intent.ACTION_DELETE, Uri.parse("package:" + LBX)));
                break;
            case READY_TO_INSTALL:
                if (!getPackageManager().canRequestPackageInstalls()) {
                    startActivity(new Intent(Settings.ACTION_MANAGE_UNKNOWN_APP_SOURCES, Uri.parse("package:" + getPackageName())));
                    return;
                }
                install();
                break;
            case DONE:
                new File(signedDir(), "base.apk").delete();
                deleteRecursive(signedDir());
                startActivity(new Intent(Intent.ACTION_DELETE, Uri.parse("package:" + getPackageName())));
                break;
            default:
        }
    }

    // ---------- patch + sign ----------

    void startPatch() {
        step = Step.PATCHING;
        refresh();
        log.setText("");
        new Thread(() -> {
            try {
                ApplicationInfo ai = getPackageManager().getApplicationInfo(LBX, 0);
                append("Versión instalada: " + getPackageManager().getPackageInfo(LBX, 0).versionName);
                File work = new File(getCacheDir(), "work");
                deleteRecursive(work);
                deleteRecursive(signedDir());
                signedDir().mkdirs();
                File unsigned = new File(getCacheDir(), "base-unsigned.apk");

                Map<String, String> ours = new TreeMap<>();
                String dir = "com/scarlata/blind";
                for (String name : Objects.requireNonNull(getAssets().list(dir))) {
                    try (InputStream in = getAssets().open(dir + "/" + name)) {
                        ours.put(name, new String(readAll(in), "UTF-8"));
                    }
                }
                Patcher.patchBase(new File(ai.sourceDir), ours, unsigned, work, this::append);
                deleteRecursive(work);

                KeyStore.PrivateKeyEntry key = signingKey();
                sign(unsigned, new File(signedDir(), "base.apk"), key);
                unsigned.delete();
                if (ai.splitSourceDirs != null) {
                    for (String s : ai.splitSourceDirs) {
                        File f = new File(s);
                        sign(f, new File(signedDir(), f.getName()), key);
                    }
                }
                append("Firmado. Piezas: " + Arrays.toString(signedDir().list()));
                ui.post(() -> { step = afterPatching(); refresh(); });
            } catch (Patcher.UnsupportedVersion e) {
                fail("Esta versión de Letterboxd todavía no es compatible (" + e.getMessage() + ").");
            } catch (Throwable e) {
                fail("Error: " + e);
            }
        }).start();
    }

    /** An app signed with this patcher's key can be updated in place; any other must be uninstalled first. */
    Step afterPatching() {
        try {
            android.content.pm.Signature[] installed = getPackageManager()
                    .getPackageInfo(LBX, PackageManager.GET_SIGNING_CERTIFICATES).signingInfo.getApkContentsSigners();
            byte[] ours = signingKey().getCertificate().getEncoded();
            boolean same = installed.length == 1 && Arrays.equals(installed[0].toByteArray(), ours);
            return same ? Step.READY_TO_INSTALL : Step.READY_TO_UNINSTALL;
        } catch (PackageManager.NameNotFoundException e) {
            return Step.READY_TO_INSTALL;
        } catch (Exception e) {
            return Step.READY_TO_UNINSTALL;
        }
    }

    void fail(String msg) {
        append(msg);
        deleteRecursive(signedDir());
        ui.post(() -> { step = Step.START; refresh(); status.setText(msg); });
    }

    KeyStore.PrivateKeyEntry signingKey() throws Exception {
        KeyStore ks = KeyStore.getInstance("AndroidKeyStore");
        ks.load(null);
        if (!ks.containsAlias(KEY_ALIAS)) {
            KeyPairGenerator kpg = KeyPairGenerator.getInstance(KeyProperties.KEY_ALGORITHM_RSA, "AndroidKeyStore");
            kpg.initialize(new KeyGenParameterSpec.Builder(KEY_ALIAS, KeyProperties.PURPOSE_SIGN)
                    .setKeySize(2048)
                    .setDigests(KeyProperties.DIGEST_SHA256, KeyProperties.DIGEST_SHA512)
                    .setSignaturePaddings(KeyProperties.SIGNATURE_PADDING_RSA_PKCS1)
                    .setCertificateSubject(new javax.security.auth.x500.X500Principal("CN=Rating a ciegas"))
                    .setCertificateNotAfter(new Date(System.currentTimeMillis() + 30L * 365 * 24 * 3600 * 1000))
                    .build());
            kpg.generateKeyPair();
        }
        return (KeyStore.PrivateKeyEntry) ks.getEntry(KEY_ALIAS, null);
    }

    void sign(File in, File out, KeyStore.PrivateKeyEntry key) throws Exception {
        append("Firmando " + in.getName());
        PrivateKey pk = key.getPrivateKey();
        X509Certificate cert = (X509Certificate) key.getCertificate();
        ApkSigner.SignerConfig sc = new ApkSigner.SignerConfig.Builder("ratingciegas", pk, Collections.singletonList(cert)).build();
        new ApkSigner.Builder(Collections.singletonList(sc))
                .setInputApk(in)
                .setOutputApk(out)
                .setMinSdkVersion(31)
                .setV1SigningEnabled(false)
                .setV2SigningEnabled(true)
                .setV3SigningEnabled(true)
                .build()
                .sign();
    }

    // ---------- install ----------

    void install() {
        step = Step.INSTALLING;
        refresh();
        new Thread(() -> {
            try {
                PackageInstaller pi = getPackageManager().getPackageInstaller();
                PackageInstaller.SessionParams p = new PackageInstaller.SessionParams(PackageInstaller.SessionParams.MODE_FULL_INSTALL);
                p.setAppPackageName(LBX);
                int id = pi.createSession(p);
                try (PackageInstaller.Session s = pi.openSession(id)) {
                    File[] files = Objects.requireNonNull(signedDir().listFiles());
                    for (File f : files) {
                        try (InputStream in = new FileInputStream(f);
                             OutputStream os = s.openWrite(f.getName(), 0, f.length())) {
                            byte[] buf = new byte[1 << 16];
                            int r;
                            while ((r = in.read(buf)) > 0) os.write(buf, 0, r);
                            s.fsync(os);
                        }
                    }
                    Intent cb = new Intent(this, MainActivity.class).setAction(ACTION_INSTALL_STATUS)
                            .addFlags(Intent.FLAG_ACTIVITY_SINGLE_TOP);
                    PendingIntent pend = PendingIntent.getActivity(this, id, cb,
                            PendingIntent.FLAG_UPDATE_CURRENT | PendingIntent.FLAG_MUTABLE);
                    s.commit(pend.getIntentSender());
                }
                append("Instalación enviada");
            } catch (Throwable e) {
                ui.post(() -> { step = Step.READY_TO_INSTALL; refresh(); status.setText("No se pudo instalar: " + e); });
            }
        }).start();
    }

    void handleInstallIntent(Intent intent) {
        if (intent == null || !ACTION_INSTALL_STATUS.equals(intent.getAction())) return;
        int st = intent.getIntExtra(PackageInstaller.EXTRA_STATUS, PackageInstaller.STATUS_FAILURE);
        if (st == PackageInstaller.STATUS_PENDING_USER_ACTION) {
            @SuppressWarnings("deprecation") Intent confirm = intent.getParcelableExtra(Intent.EXTRA_INTENT);
            if (confirm != null) startActivity(confirm);
        } else if (st == PackageInstaller.STATUS_SUCCESS) {
            deleteRecursive(signedDir());
            step = Step.DONE;
            append("Instalada");
            refresh();
        } else {
            String msg = intent.getStringExtra(PackageInstaller.EXTRA_STATUS_MESSAGE);
            step = Step.READY_TO_INSTALL;
            refresh();
            status.setText("No se pudo instalar (" + st + "): " + msg);
        }
    }

    // ---------- helpers ----------

    boolean isInstalled(String pkg) {
        try {
            getPackageManager().getApplicationInfo(pkg, 0);
            return true;
        } catch (PackageManager.NameNotFoundException e) {
            return false;
        }
    }

    void append(String s) {
        ui.post(() -> log.append(s + "\n"));
    }

    int dp(float v) { return Math.round(v * getResources().getDisplayMetrics().density); }

    static byte[] readAll(InputStream in) throws IOException {
        ByteArrayOutputStream bo = new ByteArrayOutputStream();
        byte[] buf = new byte[8192];
        int r;
        while ((r = in.read(buf)) > 0) bo.write(buf, 0, r);
        return bo.toByteArray();
    }

    static void deleteRecursive(File f) {
        if (f == null || !f.exists()) return;
        File[] kids = f.listFiles();
        if (kids != null) for (File k : kids) deleteRecursive(k);
        f.delete();
    }
}
