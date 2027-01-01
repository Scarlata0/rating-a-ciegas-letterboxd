# Blind Rating for Letterboxd · Rating a ciegas para Letterboxd

![Blind Rating](store/images/captura-en-1.png)

Browser extension for Chrome and Firefox (desktop and Android) that hides a film's average rating on Letterboxd until you log it or choose to reveal it, like a spoiler warning.

*Unofficial extension, not affiliated with Letterboxd, FilmAffinity, IMDb, Rotten Tomatoes, Metacritic, TMDB or Nuvio. It uses TMDB but is not endorsed or certified by TMDB.*

## English

- On every film page (`letterboxd.com/film/…`) the average rating and the ratings chart are hidden behind a notice, before the page is painted.
- When the film is marked as watched in your account (logged, rated or ticked), the rating shows up on its own, instantly.
- To see it earlier: **Show rating** → **Yes, show me**.
- Once the rating is visible, the ones from other sites show up below it in the same style: **FilmAffinity** (average, votes and 1–10 chart; the only one on by default), **IMDb** (average, votes and 1–10 chart), **Rotten Tomatoes** and **Metacritic** (critics and users). Hover a block (or tap it on a phone) to see its score out of 5. Nothing is requested until the Letterboxd rating unlocks.
- Options (toolbar icon): choose which sites to show (the browser asks for access when you add one); also hide other members' stars in reviews and friends' activity (on by default); remember films you revealed manually.
- Firefox only: a **Go to Nuvio** button below Watch, Like and Watchlist opens the film in the [Nuvio](https://nuvio.tv) app (signed-in members). On Windows, Nuvio doesn't register its links, so the button needs [this small launcher](windows/README.md).
- **Posters:** the pencil on a film's poster lets you choose another one from TMDB. It only changes in your browser.
- **Tools** (in Spanish only for now, in Letterboxd's own menu; turn them on or off from the toolbar icon): *¿Qué vemos?* chooses from your watchlist, one shared by several members or recommendations, with a roulette or a list; *Mapa de películas* is a map of more than 12,000 films by mood, genre, period and part of the world; *Rutas de directores* draws a route through a director's films and says why each one is there. They only read your account.
- If you update from 1.5.0 in Firefox, click the toolbar icon and **Turn on across Letterboxd**: Firefox doesn't grant new sites on its own.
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
- **Pósters:** el lápiz del póster de una película deja elegir otro de TMDB. Solo cambia en tu navegador.
- **Utilidades** (solo en español, en el menú de Letterboxd; se activan y desactivan en el icono de la extensión): *¿Qué vemos?* elige de tu watchlist, de la de varias personas o entre recomendadas, con ruleta o lista; *Mapa de películas*, con más de 12.000 por mood, género, época y zona del mundo; *Rutas de directores* traza un camino por las películas de un director y explica cada parada. Solo leen tu cuenta.
- Si actualizas desde la 1.5.0 en Firefox, pulsa el icono de la extensión y **Activar en todo Letterboxd**: Firefox no concede sitios nuevos por su cuenta.
- Sin analíticas, sin servidores propios y sin código remoto. Para mostrar las notas de otras webs, consulta a Wikidata y a las webs elegidas la película que has desbloqueado, sin cookies. Ver [PRIVACY.md](PRIVACY.md).

Instalación desde el código y empaquetado: igual que en la sección en inglés. Los textos de las fichas de tienda están en [store/LISTING.es.md](store/LISTING.es.md).

## Android app
The Letterboxd Android app can be patched with the same behaviour. See [android/README.md](android/README.md). / También para la app de Android: ver [android/README.md](android/README.md).

## License
[MIT](LICENSE)

The film map is made from [Wikidata](https://www.wikidata.org) (CC0); see [map/README.md](map/README.md).

IMDb ratings come from its API, whose terms only allow limited private and non-commercial use (this project has no agreement with IMDb), or, when that doesn't answer, from its [non-commercial datasets](https://developer.imdb.com/non-commercial-datasets/), which ask for this notice: Information courtesy of IMDb (https://www.imdb.com). Used with permission. Each user's browser or phone downloads them; none are included here.
