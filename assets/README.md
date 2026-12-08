# assets/

The downloads the book and the website are built from, kept in git so that a build needs no network. All of them are
under open licences that allow sharing them; nothing from Onyx Path's community kit goes here (`kit/` stays out of
git).

- `photos/`: the photos of the image bank, as downloaded by `tools/art_bank.py` (one file per bank id). Their
  authors, sources and licences (CC0, public domain, CC BY, CC BY-SA) are in `art/bank.yaml`, and the book and the
  site credit them. `build/art/` holds the filtered copies the book uses.
- `osm/`: the maps' OpenStreetMap data, downloaded by `tools/maps.py` through the Overpass API. © OpenStreetMap
  contributors, under the Open Database License (ODbL); every map and the credits say so.
- `dem/`: the terrain tiles under the maps (Terrain Tiles on AWS Open Data, Terrarium PNGs, from SRTM and other
  public sources).
