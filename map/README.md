# The film map's data

`extension/tools/atlas.bin` holds the films of "Mapa de películas": title, Letterboxd address, year, length, region, genres, moods and place on the map. It all comes from [Wikidata](https://www.wikidata.org) (CC0), and how many Wikipedias have a film decides which ones get in. There is no data from IMDb, TMDB or Letterboxd in it.

To make it again (Python 3 with numpy), in this folder:
```sh
python3 fetch.py   # asks query.wikidata.org and keeps the answers in data/
python3 films.py   # chooses the films
python3 build.py   # places them and writes ../extension/tools/atlas.bin
```
Regions are in `zones.py`, moods in `build.py`, and what counts as indie in `indie.py`.
