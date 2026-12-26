# Fichas para las tiendas

Todo lo que hay que copiar y pegar al subir la extensión. Imágenes en `images/`.

## Paquetes
| Tienda | Archivo |
|---|---|
| Chrome Web Store | `dist/rating-a-ciegas-chrome-1.3.0.zip` |
| Firefox Add-ons (AMO) | `dist/rating-a-ciegas-firefox-1.3.0.zip` |

El nombre, la descripción corta y los textos de la extensión salen solos en español o inglés según el idioma del navegador (`_locales/`).

---

## Textos de la ficha

**Nombre** (lo toma del paquete): Rating a ciegas para Letterboxd / Blind Rating for Letterboxd

**Descripción corta** (lo toma del paquete, máx. 132 caracteres):
- ES: Oculta la nota media de cada película en Letterboxd hasta que la registres o decidas verla, como un aviso de spoiler.
- EN: Hides the average rating of every film on Letterboxd until you log it or choose to see it, like a spoiler warning.

**Descripción larga — Español**
```
¿Te ha pasado entrar en la ficha de una película, ver un 2,8 y llegar al cine con las expectativas por los suelos? Rating a ciegas tapa la nota media de Letterboxd para que veas cada película sin que la opinión de la gente te condicione.

Cómo funciona
• En la ficha de cada película, la nota media y la gráfica de puntuaciones quedan ocultas tras un aviso.
• Cuando registras la película o la marcas como vista, la nota aparece sola, al momento.
• ¿La quieres ver antes? Pulsa «Mostrar puntuación» y confirma, igual que un aviso de spoiler.
• Con la nota ya desbloqueada, verás también la de FilmAffinity, con sus votos y su gráfica del 1 al 10. Si quieres, añade IMDb, Rotten Tomatoes y Metacritic. Pasa el ratón por encima para verlas sobre 5.

Opciones
• Elegir qué notas de otras webs se muestran (por defecto, solo FilmAffinity).
• Ocultar también las estrellas de otros usuarios en reseñas y en la actividad de amigos (activado por defecto).
• Recordar las películas que desvelas a mano, y volver a ocultarlas cuando quieras.

Privacidad
El autor no recibe ningún dato. Para mostrar las notas de otras webs, la extensión consulta la película desbloqueada en Wikidata y en las webs que elijas, sin cookies; puedes desactivarlas todas.

Notas de IMDb: Information courtesy of IMDb (https://www.imdb.com). Used with permission.

Extensión no oficial, sin relación con Letterboxd, FilmAffinity, IMDb, Rotten Tomatoes ni Metacritic.
```

**Descripción larga — English**
```
Ever opened a film page, seen a 2.8 and walked into the cinema expecting the worst? Blind Rating hides Letterboxd's average rating so you can watch every film without the crowd's opinion shaping yours.

How it works
• On every film page, the average rating and the ratings chart are hidden behind a notice.
• Once you log the film or mark it as watched, the rating shows up on its own, instantly.
• Want to see it earlier? Click "Show rating" and confirm, just like a spoiler warning.
• Once the rating unlocks, you also get the FilmAffinity one, with its vote count and 1–10 chart. Add IMDb, Rotten Tomatoes and Metacritic if you like. Hover them to see them out of 5.

Options
• Choose which other sites' ratings to show (only FilmAffinity by default).
• Also hide other members' star ratings in reviews and friends' activity (on by default).
• Remember the films you reveal manually, and hide them again whenever you like.

Privacy
The author receives no data. To show other sites' ratings, the extension looks up the unlocked film on Wikidata and the sites you choose, without cookies; you can turn them all off.

IMDb ratings: Information courtesy of IMDb (https://www.imdb.com). Used with permission.

Unofficial extension, not affiliated with Letterboxd, FilmAffinity, IMDb, Rotten Tomatoes or Metacritic.
```

---

## Chrome Web Store (chrome.google.com/webstore/devconsole)
Hace falta una cuenta de desarrollador (pago único de 5 USD, lo haces tú).

**Pestaña Paquete:** sube `rating-a-ciegas-chrome-1.3.0.zip`.

**Ficha de Play Store → Store listing**
- Categoría: Entretenimiento (Entertainment). Alternativa: Herramientas de búsqueda / Funcionales.
- Idioma principal: Inglés. Añade Español con su descripción larga.
- Icono de la tienda: lo toma del paquete (128×128).
- Capturas (1280×800): `captura-en-1..4.png` para inglés, `captura-es-1..4.png` para español.
- Imagen promocional pequeña (440×280): `promo-pequena-440x280.png`.
- Imagen de marquesina (1400×560, opcional): `promo-marquesina-1400x560.png`.
- Sitio web / soporte: opcional (si creas un repo en GitHub, pon su URL).

**Pestaña Prácticas de privacidad**
- Finalidad única: `Ocultar la nota media de las películas en letterboxd.com hasta que el usuario registre la película o decida verla.` (EN: `Hide the average film rating on letterboxd.com until the user logs the film or chooses to reveal it.`)
- Justificación de `storage`: `Guarda localmente los ajustes del usuario y la lista de películas vistas o desveladas para saber cuándo mostrar la nota.` (EN: `Stores the user's settings and the list of watched/revealed films locally, to know when the rating can be shown.`)
- Justificación de `scripting`: `Registra el script que lee la gráfica en la página de notas de IMDb, solo si el usuario activa IMDb.` (EN: `Registers the script that reads the chart on IMDb's ratings page, only if the user turns IMDb on.`)
- Justificación del permiso de host (`https://letterboxd.com/film/*`): `El script de contenido solo actúa en las fichas de película de Letterboxd para ocultar la nota y mostrar el aviso.` (EN: `The content script only runs on Letterboxd film pages to hide the rating and show the notice.`)
- Justificación de los permisos de host (`*.filmaffinity.com`, `query.wikidata.org`): `Leer la nota de FilmAffinity de la película abierta y localizar su ficha a partir del identificador de IMDb, TMDB o Letterboxd.` (EN: `Read the FilmAffinity rating of the open film and find its page from the IMDb, TMDB or Letterboxd identifier.`)
- Justificación de los permisos opcionales (`datasets.imdbws.com`, `www.imdb.com`, `*.rottentomatoes.com`, `*.metacritic.com`): `Leer la nota en IMDb, Rotten Tomatoes o Metacritic. Solo se piden si el usuario activa esa web en las opciones.` (EN: `Read the rating on IMDb, Rotten Tomatoes or Metacritic. Only requested when the user turns that site on in the options.`)
- ¿Usa código remoto? **No.**
- Uso de datos: marca **Historial web** (la película desbloqueada se consulta en Wikidata y en las webs elegidas). Marca las tres certificaciones (no se venden datos, no se usan para otros fines, no para créditos).
- URL de la política de privacidad: publica `PRIVACY.md` (p. ej. en un Gist o GitHub Pages) y pega el enlace.

**Pestaña Distribución:** Pública, todos los países.

---

## Firefox Add-ons (addons.mozilla.org/developers)
Cuenta gratuita de Firefox. Si ya subiste antes una versión «sin listar» con el mismo id (`rating-a-ciegas@scarlata`), sube esta como **nueva versión** de ese mismo complemento y cambia la visibilidad a «En este sitio».

1. **Submit a New Add-on** → «En este sitio» (listado) → sube `rating-a-ciegas-firefox-1.3.0.zip`.
2. Compatibilidad: Firefox y Firefox para Android.
3. ¿Código fuente? **No** hace falta: el código no está minificado ni compilado.
4. Ficha:
   - Nombre y resumen: se toman del paquete.
   - Descripción: la descripción larga de arriba (añade la traducción en «Gestionar idiomas»).
   - Categorías: en Firefox, **Photos, Music & Videos** (Fotos, música y vídeos) y/o **Games & Entertainment**. En Android elige la equivalente de entretenimiento si aparece, si no **Other**.
   - Etiquetas: letterboxd, movies, spoilers, ratings.
   - Licencia: recomiendo **MIT** (la eliges tú).
   - Política de privacidad: pega el texto de `PRIVACY.md`.
   - Notas para el revisor: `No remote code. Content script on https://letterboxd.com/film/*, storage.local for settings and cache. Once a rating is unlocked, the background script looks the film up on query.wikidata.org and www.filmaffinity.com (no cookies) and the FilmAffinity block appears below the Letterboxd chart. IMDb (official title.ratings.tsv.gz dataset, cached for a week; its chart is read by imdb.js from the imdb.com ratings page when the user opens it), Rotten Tomatoes and Metacritic are off by default; turning one on in the popup requests its optional host permission. To test: open https://letterboxd.com/film/parasite-2019/ — the Ratings section shows a notice; "Show rating" → "Yes, show me" reveals it. If logged in, a film marked as watched shows the rating directly.`
5. Imágenes: icono 128 sale del paquete; capturas `captura-*.png` (AMO admite 1280×800).
