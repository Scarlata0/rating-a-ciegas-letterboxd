# Blind Rating for Letterboxd · Rating a ciegas para Letterboxd

![Blind Rating](store/images/captura-en-1.png)

Browser extension for Chrome and Firefox (desktop and Android) that hides a film's average rating on Letterboxd until you log it or choose to reveal it, like a spoiler warning.

*Unofficial extension, not affiliated with Letterboxd or FilmAffinity.*

## English

- On every film page (`letterboxd.com/film/…`) the average rating and the ratings chart are hidden behind a notice, before the page is painted.
- When the film is marked as watched in your account (logged, rated or ticked), the rating shows up on its own, instantly.
- To see it earlier: **Show rating** → **Yes, show me**.
- Once the rating is visible, a FilmAffinity block below it shows that site's average, vote count and 1–10 chart, drawn in Letterboxd's style. Hover it (or tap it on a phone) to see the score out of 5. It stays hidden, and nothing is requested, until the Letterboxd rating unlocks. It can be turned off.
- Options (toolbar icon): also hide other members' stars in reviews and friends' activity (on by default); remember films you revealed manually.
- No analytics, no servers of ours, no remote code. The FilmAffinity block asks Wikidata and FilmAffinity about the film you unlocked, without cookies. See [PRIVACY.md](PRIVACY.md).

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
- Con la nota ya visible, debajo aparece un bloque de FilmAffinity con su media, sus votos y su gráfica del 1 al 10, al estilo de Letterboxd. Al pasar el ratón por encima (o tocarlo en el móvil) la nota pasa a ser sobre 5. Sigue oculto, y no se consulta nada, hasta que se desbloquea la nota de Letterboxd. Se puede desactivar.
- Opciones (icono de la extensión): ocultar también las estrellas de otros usuarios en reseñas y actividad de amigos (activado por defecto); recordar las películas que desvelas a mano.
- Sin analíticas, sin servidores propios y sin código remoto. El bloque de FilmAffinity consulta a Wikidata y a FilmAffinity la película que has desbloqueado, sin cookies. Ver [PRIVACY.md](PRIVACY.md).

Instalación desde el código y empaquetado: igual que en la sección en inglés. Los textos de las fichas de tienda están en [store/LISTING.es.md](store/LISTING.es.md).

## Android app
The Letterboxd Android app can be patched with the same behaviour. See [android/README.md](android/README.md). / También para la app de Android: ver [android/README.md](android/README.md).

## License
[MIT](LICENSE)
