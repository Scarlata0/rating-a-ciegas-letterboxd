# Blind Rating for Letterboxd · Rating a ciegas para Letterboxd

![Blind Rating](store/images/captura-en-1.png)

Browser extension for Chrome and Firefox (desktop and Android) that hides a film's average rating on Letterboxd until you log it or choose to reveal it, like a spoiler warning.

*Unofficial extension, not affiliated with Letterboxd, FilmAffinity, IMDb, Rotten Tomatoes, Metacritic or Nuvio.*

## English

- On every film page (`letterboxd.com/film/…`) the average rating and the ratings chart are hidden behind a notice, before the page is painted.
- When the film is marked as watched in your account (logged, rated or ticked), the rating shows up on its own, instantly.
- To see it earlier: **Show rating** → **Yes, show me**.
- Once the rating is visible, the ones from other sites show up below it in the same style: **FilmAffinity** (average, votes and 1–10 chart; the only one on by default), **IMDb** (average, votes and 1–10 chart), **Rotten Tomatoes** and **Metacritic** (critics and users). Hover a block (or tap it on a phone) to see its score out of 5. Nothing is requested until the Letterboxd rating unlocks.
- Options (toolbar icon): choose which sites to show (the browser asks for access when you add one); also hide other members' stars in reviews and friends' activity (on by default); remember films you revealed manually.
- Firefox only: a **Go to Nuvio** button below Watch, Like and Watchlist opens the film in the [Nuvio](https://nuvio.tv) app (signed-in members). On Windows, Nuvio doesn't register its links, so the button needs [this small launcher](windows/README.md).
- No analytics, no servers of ours, no remote code. To show other sites' ratings, it asks Wikidata and the sites you chose about the film you unlocked, without cookies. See [PRIVACY.md](PRIVACY.md).

### Install from source
- **Chrome / Edge / Brave:** `chrome://extensions` → enable *Developer mode* → *Load unpacked* → pick the `extension/` folder.
- **Firefox:** `about:debugging#/runtime/this-firefox` → *Load Temporary Add-on…* → pick `extension/manifest.json`.

### Build store packages
```sh
./build.sh        # creates dist/rating-a-ciegas-{chrome,firefox}-<version>.zip
npx web-ext lint -s extension
```
Store screenshots and promo images are generated with `node store/generate-images.js` (needs Playwright).

## Español

- En la ficha de cada película, la nota media y la gráfica de puntuaciones quedan ocultas tras un aviso, antes de que la página se pinte.
- Cuando la película está marcada como vista en tu cuenta (registrada, puntuada o con el ojo), la nota aparece sola, al momento.
- Para verla antes: **Mostrar puntuación** → **Sí, enséñamela**.
- Con la nota ya visible, debajo aparecen las de otras webs con el mismo estilo: **FilmAffinity** (media, votos y gráfica del 1 al 10; la única activada por defecto), **IMDb** (media, votos y gráfica del 1 al 10), **Rotten Tomatoes** y **Metacritic** (crítica y usuarios). Al pasar el ratón por encima (o tocar en el móvil) la nota pasa a ser sobre 5. No se consulta nada hasta que se desbloquea la nota de Letterboxd.
- Opciones (icono de la extensión): elegir qué webs se muestran (el navegador pide permiso al añadir una); ocultar también las estrellas de otros usuarios en reseñas y actividad de amigos (activado por defecto); recordar las películas que desvelas a mano.
- Solo en Firefox: un botón **Go to Nuvio** debajo de Watch, Like y Watchlist abre la película en la app [Nuvio](https://nuvio.tv) (con sesión iniciada). En Windows, Nuvio no registra sus enlaces, así que el botón necesita [este pequeño lanzador](windows/README.md).
- Sin analíticas, sin servidores propios y sin código remoto. Para mostrar las notas de otras webs, consulta a Wikidata y a las webs elegidas la película que has desbloqueado, sin cookies. Ver [PRIVACY.md](PRIVACY.md).

Instalación desde el código y empaquetado: igual que en la sección en inglés. Los textos de las fichas de tienda están en [store/LISTING.es.md](store/LISTING.es.md).

## Android app
The Letterboxd Android app can be patched with the same behaviour. See [android/README.md](android/README.md). / También para la app de Android: ver [android/README.md](android/README.md).

## License
[MIT](LICENSE)

IMDb ratings come from its API, whose terms only allow limited private and non-commercial use (this project has no agreement with IMDb), or, when that doesn't answer, from its [non-commercial datasets](https://developer.imdb.com/non-commercial-datasets/), which ask for this notice: Information courtesy of IMDb (https://www.imdb.com). Used with permission. Each user's browser or phone downloads them; none are included here.
