# Fichas para las tiendas

Todo lo que hay que copiar y pegar al subir la extensión. Imágenes en `images/`.

## Paquetes
| Tienda | Archivo |
|---|---|
| Chrome Web Store | `dist/rating-a-ciegas-chrome-1.6.0.zip` |
| Firefox Add-ons (AMO) | `dist/rating-a-ciegas-firefox-1.6.0.zip` |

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

Más para Letterboxd
• Pósters: pulsa el lápiz del póster de una película y elige otro de TMDB. Solo cambia en tu navegador.
• ¿Qué vemos?: una ruleta o una lista con tu watchlist, la de varias personas a la vez o películas recomendadas para ti, con filtros y el tiempo que tenéis.
• Mapa de películas: más de 12.000 películas por mood, género, época y zona del mundo.
• Rutas de directores: elige un director y sigue un camino por sus películas, con el porqué de cada parada.
Las tres últimas están en «Utilidades», en el menú de Letterboxd, y solo en español. Solo leen tu cuenta, no cambian nada.

Privacidad
El autor no recibe ningún dato. Para mostrar las notas de otras webs, la extensión consulta la película desbloqueada en Wikidata y en las webs que elijas, sin cookies; puedes desactivarlas todas. Las utilidades consultan películas en Wikidata, y el cambio de póster, en TMDB.

Las notas de IMDb vienen de su API, sin acuerdo con IMDb. Si no responde, vienen de su fichero público: Information courtesy of IMDb (https://www.imdb.com). Used with permission.

El mapa está hecho con datos de Wikidata (CC0). Esta extensión usa TMDB, pero no cuenta con su aval ni su certificación.

Extensión no oficial, sin relación con Letterboxd, FilmAffinity, IMDb, Rotten Tomatoes, Metacritic ni TMDB.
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

More for Letterboxd
• Posters: click the pencil on a film's poster and choose another one from TMDB. It only changes in your browser.
• Tools, in Spanish only for now (turn them on from the extension's icon): a roulette to choose what to watch from your watchlist, one shared by several people or films recommended for you; a map of more than 12,000 films by mood, genre, period and part of the world; and routes to get to know a director. They only read your account and change nothing in it.

Privacy
The author receives no data. To show other sites' ratings, the extension looks up the unlocked film on Wikidata and the sites you choose, without cookies; you can turn them all off. The tools look films up on Wikidata, and changing a poster, on TMDB.

IMDb ratings come from its API, with no agreement with IMDb. When it does not answer, they come from its public dataset: Information courtesy of IMDb (https://www.imdb.com). Used with permission.

The map is made with data from Wikidata (CC0). This extension uses TMDB but is not endorsed or certified by TMDB.

Unofficial extension, not affiliated with Letterboxd, FilmAffinity, IMDb, Rotten Tomatoes, Metacritic or TMDB.
```

---

## Chrome Web Store (chrome.google.com/webstore/devconsole)
Hace falta una cuenta de desarrollador (pago único de 5 USD, lo haces tú).

**Pestaña Paquete:** sube `rating-a-ciegas-chrome-1.6.0.zip`.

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
- Justificación de `storage` y `unlimitedStorage`: `Guarda localmente los ajustes, las películas vistas o desveladas, los pósters elegidos y las fichas ya leídas, para no pedirlas otra vez.` (EN: `Stores locally the settings, the watched or revealed films, the chosen posters and the film pages already read, so they aren't requested again.`)
- Justificación de `scripting`: `Carga las utilidades en la página de Letterboxd solo cuando el usuario las abre.` (EN: `Loads the tools into the Letterboxd page only when the user opens them.`)
- Justificación del permiso de host (`https://letterboxd.com/*`): `Ocultar la nota en las fichas, cambiar pósters y mostrar las utilidades dentro de Letterboxd.` (EN: `Hide the rating on film pages, change posters and show the tools inside Letterboxd.`)
- Justificación de los permisos de host (`*.filmaffinity.com`, `query.wikidata.org`, `www.themoviedb.org`): `Leer la nota de FilmAffinity, localizar fichas y datos de películas en Wikidata y mostrar los pósters de TMDB al cambiar uno.` (EN: `Read the FilmAffinity rating, find films and facts about them on Wikidata and show TMDB's posters when changing one.`)
- Justificación de los permisos opcionales (`api.graphql.imdb.com`, `datasets.imdbws.com`, `*.rottentomatoes.com`, `*.metacritic.com`): `Leer la nota en IMDb, Rotten Tomatoes o Metacritic. Solo se piden si el usuario activa esa web en las opciones.` (EN: `Read the rating on IMDb, Rotten Tomatoes or Metacritic. Only requested when the user turns that site on in the options.`)
- ¿Usa código remoto? **No.**
- Uso de datos: marca **Historial web** (la película desbloqueada se consulta en Wikidata y en las webs elegidas). Marca las tres certificaciones (no se venden datos, no se usan para otros fines, no para créditos).
- URL de la política de privacidad: publica `PRIVACY.md` (p. ej. en un Gist o GitHub Pages) y pega el enlace.

**Pestaña Distribución:** Pública, todos los países.

---

## Firefox Add-ons (addons.mozilla.org/developers)
Cuenta gratuita de Firefox. Si ya subiste antes una versión «sin listar» con el mismo id (`rating-a-ciegas@scarlata`), sube esta como **nueva versión** de ese mismo complemento y cambia la visibilidad a «En este sitio».

1. **Submit a New Add-on** → «En este sitio» (listado) → sube `rating-a-ciegas-firefox-1.6.0.zip`.
2. Compatibilidad: Firefox y Firefox para Android.
3. ¿Código fuente? **No** hace falta: el código no está minificado ni compilado.
4. Ficha:
   - Nombre y resumen: se toman del paquete.
   - Descripción: la descripción larga de arriba (añade la traducción en «Gestionar idiomas»).
   - Categorías: en Firefox, **Photos, Music & Videos** (Fotos, música y vídeos) y/o **Games & Entertainment**. En Android elige la equivalente de entretenimiento si aparece, si no **Other**.
   - Etiquetas: letterboxd, movies, spoilers, ratings.
   - Licencia: recomiendo **MIT** (la eliges tú).
   - Política de privacidad: pega el texto de `PRIVACY.md`.
   - Notas para el revisor: `No remote code, nothing minified. content.js runs on https://letterboxd.com/film/* and tools/entry.js on https://letterboxd.com/*; storage.local for settings and cache. tools/atlas.bin is a gzipped data file with films taken from Wikidata (made by map/ in the repository). The other files in tools/ are injected with scripting.executeScript only when the user opens "Utilidades" (Letterboxd menu; on by default in Spanish browsers, otherwise from the popup); they only read letterboxd.com pages with the member's session and ask Wikidata about films. The pencil on a film's poster reads www.themoviedb.org to choose another picture. Once a rating is unlocked, the background script looks the film up on query.wikidata.org and www.filmaffinity.com (no cookies) and the FilmAffinity block appears below the Letterboxd chart. IMDb (api.graphql.imdb.com, falling back to the official title.ratings.tsv.gz dataset, cached for a week), Rotten Tomatoes and Metacritic are off by default; turning one on in the popup requests its optional host permission. To test: open https://letterboxd.com/film/parasite-2019/ — the Ratings section shows a notice; "Show rating" → "Yes, show me" reveals it. If logged in, a film marked as watched shows the rating directly.`
5. Imágenes: icono 128 sale del paquete; capturas `captura-*.png` (AMO admite 1280×800).
