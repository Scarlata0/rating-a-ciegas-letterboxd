# Rating a ciegas for the Letterboxd Android app

The Letterboxd Android app cannot load browser extensions, so this folder holds a **patch you apply to your own copy of the app**. No Letterboxd code or APK is included here.

After patching, the ratings section of every film page shows a box with **Show rating** (green button) → **Are you sure?** → **Yes, show me**, like the browser extension. If the film is already marked as watched, or you log it while on the page, the rating appears on its own.

Tested with Letterboxd 3.6.13 (Android 12+). Other versions may need changes; the script stops with a clear message if the code it hooks has changed.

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

---

# Rating a ciegas para la app Android de Letterboxd

La app de Android no admite extensiones, así que aquí hay un **parche que aplicas a tu propia copia de la app**. No se incluye ningún APK ni código de Letterboxd.

Tras parchearla, la sección de puntuaciones de cada película muestra un recuadro con **Mostrar puntuación** (botón verde) → **¿Seguro?** → **Sí, enséñamela**. Si la película ya está marcada como vista, o la registras en la ficha, la nota aparece sola.

Los pasos son los mismos de arriba: saca las piezas con `adb`, ejecuta `patch.py`, desinstala la oficial e instala las piezas parcheadas con `adb install-multiple`. Google Play no actualizará la app parcheada; guarda tu clave `.jks` para poder actualizarla sin desinstalar.
