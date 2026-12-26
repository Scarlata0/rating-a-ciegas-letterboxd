# Rating a ciegas for the Letterboxd Android app

The Letterboxd Android app cannot load browser extensions, so this folder holds a **patch you apply to your own copy of the app**. No Letterboxd code or APK is included here.

After patching, the ratings section of every film page shows a box with **Show rating** (green button) → **Are you sure?** → **Yes, show me**, like the browser extension. If the film is already marked as watched, or you log it while on the page, the rating appears on its own.

Once the rating is visible, a FilmAffinity block appears below it (average, votes and 1–10 chart). Tap **⚙ Notas de otras webs** under it to add IMDb, Rotten Tomatoes or Metacritic, or to turn FilmAffinity off. Press a block to see its score out of 5; tap its badge to open the film on that site. The film is looked up on Wikidata and its page read in an off-screen WebView; IMDb's average, votes and chart come from its API; if that fails, average and votes come from its [public daily file](https://developer.imdb.com/non-commercial-datasets/) (about 9 MB, kept for a week). Nothing is requested while the rating is hidden.

Made for Letterboxd 3.6.13 (Android 12+). Other versions may need changes; the script stops with a clear message if the code it hooks has changed.

## What you need
- A computer with Python 3, Java 17+, [apktool](https://apktool.org) (`apktool.jar`) and the Android SDK build-tools (`zipalign`, `apksigner`) plus `adb`.
- The phone connected with USB debugging enabled.

## Steps
```sh
# 1. Pull every piece of the installed app (base.apk + split_config.*.apk)
mkdir splits
adb shell pm path com.letterboxd.letterboxd        # lists the paths
adb pull /data/app/.../base.apk splits/             # repeat for each split_config.*.apk

# 2. Patch and sign (creates rating-a-ciegas.jks the first time)
python3 android/patch.py splits --apktool apktool.jar --build-tools $ANDROID_HOME/build-tools/<version>

# 3. Replace the official app (the signature differs, so it must be uninstalled first)
cd patched
adb uninstall com.letterboxd.letterboxd
adb install-multiple base.apk split_config.*.apk
```
Then sign in again in the app.

## Notes
- All pieces must be installed together; `base.apk` alone fails or crashes.
- Google Play will not update the patched app. When a new version comes out, install it from Play, pull it again and repeat. Keep your `.jks` key: using the same key lets you reinstall over the patched app without losing your session.
- Signing in with Google may not work in the patched app; Letterboxd username and password does.
- How it works: `patch.py` decodes only the code (`apktool d -r`, resources untouched), adds the classes in `smali/` and one call at the end of `RatingsHistogramFragment.updateFragment$app`, rebuilds with `--api-level 34`, and swaps only the two changed `.dex` files into the original `base.apk`.
- The blocks with other sites' ratings are written in Java (`src/`). After editing it, run `build-smali.sh` to regenerate its files in `smali/`.

---

# Rating a ciegas para la app Android de Letterboxd

La app de Android no admite extensiones, así que aquí hay un **parche que aplicas a tu propia copia de la app**. No se incluye ningún APK ni código de Letterboxd.

Tras parchearla, la sección de puntuaciones de cada película muestra un recuadro con **Mostrar puntuación** (botón verde) → **¿Seguro?** → **Sí, enséñamela**. Si la película ya está marcada como vista, o la registras en la ficha, la nota aparece sola.

Con la nota ya visible, debajo sale un bloque de FilmAffinity (media, votos y gráfica del 1 al 10). En **⚙ Notas de otras webs**, justo debajo, puedes añadir IMDb (también con gráfica), Rotten Tomatoes y Metacritic, o quitar FilmAffinity. Al presionar un bloque, la nota pasa a ser sobre 5; al tocar su etiqueta se abre la ficha en esa web. Mientras la nota está oculta no se consulta nada.

Los pasos son los mismos de arriba: saca las piezas con `adb`, ejecuta `patch.py`, desinstala la oficial e instala las piezas parcheadas con `adb install-multiple`. Google Play no actualizará la app parcheada; guarda tu clave `.jks` para poder actualizarla sin desinstalar.

---

# Patcher app (no computer needed) / App parcheadora (sin ordenador)

`android/patcher/` is a small Android app that does the same on the phone: it reads the Letterboxd app you installed from Google Play, patches it, signs it with a key kept in the phone's Keystore, asks you to uninstall the official app, installs the patched one and then offers to uninstall itself. Every install and uninstall step shows Android's own confirmation; an app cannot do them silently. If the installed Letterboxd is already patched, it only replaces our code with the current one, and when the key is the same it updates the app in place without signing you out. It contains no Letterboxd code.

Build: open `android/patcher` in Android Studio, or run `./gradlew assembleRelease` with the Android SDK installed (`local.properties` → `sdk.dir=...`).

`android/patcher/` es una app que hace lo mismo en el móvil: lee la Letterboxd instalada desde Play, la parchea, la firma con una clave guardada en el Keystore del móvil, pide desinstalar la oficial, instala la parcheada y al final ofrece borrarse a sí misma. Android pide confirmación en cada instalación y desinstalación. Si la Letterboxd instalada ya está parcheada, solo cambia nuestro código por el actual, y si la clave es la misma la actualiza sin desinstalar ni cerrar tu sesión.

IMDb ratings are read from its API, whose terms only allow limited private and non-commercial use; this project has no agreement with IMDb. When the API does not answer, the score comes from its [non-commercial datasets](https://developer.imdb.com/non-commercial-datasets/), shown with the notice they ask for: Information courtesy of IMDb (https://www.imdb.com). Used with permission.
