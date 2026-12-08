#!/usr/bin/env python3
"""Draw the base layers of the book's maps (book/maps.yaml) from OpenStreetMap and SRTM terrain data.

For each map it downloads, once, the OpenStreetMap features it needs through the Overpass API
(assets/osm/<map>-features.json, <map>-urban.json) and the terrain tiles under it (Terrain Tiles on AWS Open Data,
Terrarium PNGs: assets/dem/<z>/<x>/<y>.png), and writes to build/maps/:
  <map>.jpg    the land: paper colour, the built-up areas and the national parks tinted, shaded by the terrain; an
               opaque picture (the PDF gets no soft masks)
  <map>.svg    the sea, lakes, rivers, roads, railway and park edges, as vectors
  <map>.json   the projection for book/template.typ (book-map): the edges and the size in pt, in Web Mercator like
               the tiles
Typst sets the frame, the pins, the names, the scale and the keys over them. A map is drawn again when its files are
older than book/maps.yaml, this script or its data; delete assets/osm/<map>-*.json to download its data again.
Without network (or with CARACAS_OFFLINE=1) a map whose data isn't downloaded yet gets blank layers (plain land, no
sea or roads, marked by build/maps/<map>.blank) and its projection: the frame, pins and names stay where they belong,
for a proof. The next build that can download draws it.
Credits (book/chapters/97-mapas.typ): map data © OpenStreetMap contributors (ODbL); SRTM data courtesy of the U.S.
Geological Survey. The sea is OpenStreetMap's, so no bathymetry (ETOPO1) shows.

    ../curseborne-es/.venv/bin/python tools/maps.py        # needs numpy, Pillow, PyYAML
"""
import json
import math
import os
import sys
import time
import urllib.error
import urllib.parse
import urllib.request
from pathlib import Path

import numpy as np
import yaml
from PIL import Image, ImageDraw

ROOT = Path(__file__).resolve().parent.parent
CONFIG = ROOT / 'book' / 'maps.yaml'
OSM = ROOT / 'assets' / 'osm'   # the downloads, committed (ODbL; credited on every map)
DEM = ROOT / 'assets' / 'dem'   # committed too (SRTM-derived, public domain)
OUT = ROOT / 'build' / 'maps'
# Public Overpass servers, tried in order (https://wiki.openstreetmap.org/wiki/Overpass_API); OVERPASS=<url> picks one
OVERPASS = [os.environ['OVERPASS']] if os.environ.get('OVERPASS') else [
    'https://ovp.dresel.systems/api-sa/interpreter',          # South America only; 4 parallel queries per IP
    'https://maps.vk.com/osm/tools/overpass/api/interpreter',
    'https://overpass-api.de/api/interpreter',                # the main server, often busy
]
TERRAIN = 'https://s3.amazonaws.com/elevation-tiles-prod/terrarium/{z}/{x}/{y}.png'
CONTACT = os.environ.get('WIKIMEDIA_CONTACT', 'https://jabelardo.github.io/curseborne-caracas-2010').strip()
UA = 'curseborne-caracas-maps/0.1 (book layout tool' + (f'; {CONTACT})' if CONTACT else ')')
DPI = 300

# Colours (sRGB): land and park are multiplied by the shading; the rest are vectors
LAND = np.array([234, 227, 211], dtype=np.float32)
URBAN_TINT = np.array([219, 204, 189], dtype=np.float32)
PARK = np.array([213, 221, 195], dtype=np.float32)
WATER = '#34424f'
PARK_EDGE = '#4d6b3c'
INK = '#2a2326'
ROAD = {    # class: (width at 20 pt/km, colour)
    'motorway': (1.5, INK), 'trunk': (1.15, INK), 'primary': (0.8, '#4a4245'), 'secondary': (0.5, '#6f6669'),
    'tertiary': (0.45, '#857c7e'), 'unclassified': (0.35, '#968e8f'), 'residential': (0.35, '#968e8f'),
    'living_street': (0.35, '#968e8f'), 'pedestrian': (0.35, '#968e8f'),
}
LIGHT = (math.radians(315), math.radians(45))     # the sun for the shading: azimuth and altitude


def merc(lat):
    """Web Mercator northing of a latitude, in degrees."""
    return math.degrees(math.log(math.tan(math.pi / 4 + math.radians(lat) / 2)))


def unmerc(y):
    return math.degrees(2 * math.atan(math.exp(math.radians(y))) - math.pi / 2)


class Projection:
    """lon/lat → pt on the map (x east, y down from the top edge)."""

    def __init__(self, m):
        self.west, self.east, self.north = m['west'], m['east'], m['north']
        self.width = float(m['width'])
        self.k = self.width / (self.east - self.west)          # pt per degree of longitude
        if 'height' in m:
            self.height = float(m['height'])
            self.south = unmerc(merc(self.north) - self.height / self.k)
        else:
            self.south = m['south']
            self.height = (merc(self.north) - merc(self.south)) * self.k
        self.top = merc(self.north)

    def xy(self, lon, lat):
        return (lon - self.west) * self.k, (self.top - merc(lat)) * self.k

    def pt_per_km(self):
        lat = (self.north + self.south) / 2
        return self.k / (111.32 * math.cos(math.radians(lat)))


# ---------------------------------------------------------------------------------------------------------------
# Downloads

def http(url, data=None, tries=8, wait=15):
    """GET (or POST data) with retries: the public Overpass server is often busy and asks to back off."""
    for i in range(tries):
        try:
            req = urllib.request.Request(url, data=data, headers={'User-Agent': UA})
            with urllib.request.urlopen(req, timeout=400) as r:
                return r.read()
        except urllib.error.HTTPError as err:
            if err.code not in (429, 502, 503, 504) or i == tries - 1:
                raise
        except (urllib.error.URLError, TimeoutError):
            if i == tries - 1:
                raise
        print(f'  busy; again in {wait} s', file=sys.stderr)
        time.sleep(wait)
        wait = min(wait * 2, 300)


URBAN = '^(residential|commercial|industrial|retail)$'


def osm_data(name, m, proj, part):
    """One part of a map's OpenStreetMap data: 'features' (coast, water, roads, railway, parks) or 'urban' (the
    built-up areas), each downloaded once."""
    path = OSM / f'{name}-{part}.json'
    if path.exists():
        return json.loads(path.read_text(encoding='utf-8'))
    pad = 0.02
    bbox = f'({proj.south - pad},{proj.west - pad},{proj.north + pad},{proj.east + pad})'
    roads = '|'.join(m['roads'])
    if part == 'urban':
        body = f'way["landuse"~"{URBAN}"]{bbox};relation["landuse"~"{URBAN}"]{bbox};'
    else:
        body = f'''way["natural"="coastline"]{bbox};
  way["waterway"="river"]{bbox};
  way["natural"="water"]{bbox};
  relation["natural"="water"]{bbox};
  way["landuse"="reservoir"]{bbox};
  way["highway"~"^({roads})(_link)?$"]{bbox};
  way["railway"="rail"]{bbox};
  relation["boundary"="national_park"]{bbox};'''
    query = f'[out:json][timeout:300];\n(\n  {body}\n);\nout geom;'
    print(f'  {name}: OpenStreetMap {part} (Overpass)')
    data = None
    for _ in range(3):
        for server in OVERPASS:
            try:
                body = http(server, urllib.parse.urlencode({'data': query}).encode(), tries=2)
                data = json.loads(body)
            except (urllib.error.URLError, TimeoutError, ValueError) as err:
                print(f'  {server}: no data ({type(err).__name__})', file=sys.stderr)
                data = None
                continue
            if 'error' not in data.get('remark', ''):
                break
            print(f'  {server}: {data["remark"].strip()[:120]}', file=sys.stderr)
            data = None
        if data is not None:
            break
        print('  no Overpass server gave data; trying again in 60 s', file=sys.stderr)
        time.sleep(60)
    else:
        sys.exit(f'Overpass gave no {part} for {name}')
    OSM.mkdir(parents=True, exist_ok=True)
    path.write_text(json.dumps(data), encoding='utf-8')
    return data


def tile(z, x, y):
    path = DEM / str(z) / str(x) / f'{y}.png'
    if not path.exists():
        body = http(TERRAIN.format(z=z, x=x, y=y), wait=5)
        if not body.startswith(b'\x89PNG\r\n\x1a\n'):
            sys.exit(f'terrain tile {z}/{x}/{y} is not a PNG')
        path.parent.mkdir(parents=True, exist_ok=True)
        path.write_bytes(body)
    rgb = np.asarray(Image.open(path).convert('RGB'), dtype=np.float32)
    return rgb[..., 0] * 256 + rgb[..., 1] + rgb[..., 2] / 256 - 32768


# ---------------------------------------------------------------------------------------------------------------
# The land picture

def shading(m, proj, w, h):
    """The terrain's light (1 = flat ground) on a w × h grid over the map."""
    z = m['dem-zoom']
    size = 256 * 2 ** z

    def gx(lon):
        return (lon + 180) / 360 * size

    def gy(lat):
        return (1 - math.radians(merc(lat)) / math.pi) / 2 * size

    tx0, tx1 = int(gx(proj.west) // 256) - 1, int(gx(proj.east) // 256) + 1
    ty0, ty1 = int(gy(proj.north) // 256) - 1, int(gy(proj.south) // 256) + 1
    elev = np.vstack([np.hstack([tile(z, x, y) for x in range(tx0, tx1 + 1)]) for y in range(ty0, ty1 + 1)])
    cell = 40075016.686 * math.cos(math.radians((proj.north + proj.south) / 2)) / size
    d_south, d_east = np.gradient(elev, cell)
    ge, gn = d_east * m['relief'], -d_south * m['relief']
    az, alt = LIGHT
    light = (-ge * math.cos(alt) * math.sin(az) - gn * math.cos(alt) * math.cos(az) + math.sin(alt))
    light = light / np.sqrt(ge ** 2 + gn ** 2 + 1) / math.sin(alt)
    # output pixel → tile pixel: both are Mercator, so the map is affine
    x0, y0 = tx0 * 256, ty0 * 256
    mn, ms = math.radians(merc(proj.north)), math.radians(merc(proj.south))
    a = (proj.east - proj.west) / w / 360 * size
    c = gx(proj.west) - x0
    e = (mn - ms) / (2 * math.pi * h) * size
    f = (1 - mn / math.pi) / 2 * size - y0
    img = Image.fromarray(light.astype(np.float32), 'F')
    return np.asarray(img.transform((w, h), Image.AFFINE, (a, 0, c, 0, e, f), resample=Image.BILINEAR))


def land_picture(m, proj, urban, parks):
    s = DPI / 72
    w, h = round(proj.width * s), round(proj.height * s)

    def mask(rings):
        img = Image.new('L', (2 * w, 2 * h), 0)
        draw = ImageDraw.Draw(img)
        for ring in rings:
            draw.polygon([(x * 2 * s, y * 2 * s) for x, y in ring], fill=255)
        return np.asarray(img.resize((w, h), Image.BOX), dtype=np.float32)[..., None] / 255

    town, park = mask(urban), mask(parks)
    base = LAND * (1 - town) + URBAN_TINT * town
    base = base * (1 - park) + PARK * park
    tone = np.clip(1 + 0.45 * (shading(m, proj, w, h) - 1), 0.8, 1.06)[..., None]
    rgb = np.clip(base * tone, 0, 255).astype(np.uint8)
    return Image.fromarray(rgb, 'RGB')


# ---------------------------------------------------------------------------------------------------------------
# Geometry

def merge(lines, reverse_ok=True):
    """Join lines that share end points (coastline ways keep their direction: land on the left)."""
    lines = [list(l) for l in lines if len(l) > 1]
    out = []
    while lines:
        cur = lines.pop()
        joined = True
        while joined:
            joined = False
            for i, l in enumerate(lines):
                if l[0] == cur[-1]:
                    cur = cur + l[1:]
                elif l[-1] == cur[0]:
                    cur = l[:-1] + cur
                elif reverse_ok and l[-1] == cur[-1]:
                    cur = cur + l[::-1][1:]
                elif reverse_ok and l[0] == cur[0]:
                    cur = l[::-1][:-1] + cur
                else:
                    continue
                lines.pop(i)
                joined = True
                break
        out.append(cur)
    return out


def coords(geometry):
    return [(round(g['lon'], 7), round(g['lat'], 7)) for g in geometry]


def area(ring):
    return abs(sum(x0 * y1 - x1 * y0 for (x0, y0), (x1, y1) in zip(ring, ring[1:] + ring[:1]))) / 2


def thin(points, tol=0.12):
    """Drop points closer than tol pt to the last one kept (the line's ends stay)."""
    if len(points) < 3:
        return points
    out = [points[0]]
    for p in points[1:-1]:
        if math.hypot(p[0] - out[-1][0], p[1] - out[-1][1]) >= tol:
            out.append(p)
    out.append(points[-1])
    return out


def clip_runs(points, w, h, margin=12):
    """The parts of a line near the map: runs of segments whose box meets the map's (with a margin)."""
    runs, run = [], []
    for p, q in zip(points, points[1:]):
        if max(p[0], q[0]) < -margin or min(p[0], q[0]) > w + margin or \
                max(p[1], q[1]) < -margin or min(p[1], q[1]) > h + margin:
            if run:
                runs.append(run)
                run = []
            continue
        if not run:
            run = [p]
        run.append(q)
    if run:
        runs.append(run)
    return runs


def path_d(points, close=False):
    d = 'M' + ' '.join(f'{x:.1f} {y:.1f}' for x, y in points)
    return d + 'Z' if close else d


# ---------------------------------------------------------------------------------------------------------------
# One map

def draw(name, m):
    proj = Projection(m)
    data = osm_data(name, m, proj, 'features')
    urban = osm_data(name, m, proj, 'urban')
    w, h = proj.width, proj.height
    scale = proj.pt_per_km() / 20          # line widths are set for 20 pt/km
    widths = max(0.6, min(scale, 1.8))

    def project(line):
        return [proj.xy(lon, lat) for lon, lat in line]

    coast, rivers, waters, parks, rails, roads = [], [], [], [], [], {}
    for el in data['elements']:
        tags = el.get('tags', {})
        if el['type'] == 'way':
            line = coords(el['geometry'])
            if tags.get('natural') == 'coastline':
                coast.append(line)
            elif tags.get('waterway') == 'river':
                rivers.append((line, tags.get('tunnel') in ('yes', 'culvert')))
            elif tags.get('natural') == 'water' or tags.get('landuse') == 'reservoir':
                if line[0] == line[-1]:
                    waters.append(line)
            elif tags.get('railway') == 'rail':
                rails.append((line, tags.get('tunnel') == 'yes'))
            elif 'highway' in tags:
                cls = tags['highway'].removesuffix('_link')
                roads.setdefault(cls, []).append((line, tags.get('tunnel') == 'yes'))
        elif el['type'] == 'relation':
            outers = [coords(mb['geometry']) for mb in el.get('members', [])
                      if mb['type'] == 'way' and mb.get('role') in ('outer', '') and 'geometry' in mb]
            rings = [r for r in merge(outers) if r[0] == r[-1]]
            if tags.get('boundary') == 'national_park':
                parks += rings
            else:
                waters += rings

    urban_rings = []
    for el in urban['elements']:
        if el['type'] == 'way' and el['geometry'][0] == el['geometry'][-1]:
            urban_rings.append(project(coords(el['geometry'])))
        elif el['type'] == 'relation':
            outers = [coords(mb['geometry']) for mb in el.get('members', [])
                      if mb['type'] == 'way' and mb.get('role') in ('outer', '') and 'geometry' in mb]
            urban_rings += [project(r) for r in merge(outers) if r[0] == r[-1]]
    park_rings = [project(r) for r in parks]
    OUT.mkdir(parents=True, exist_ok=True)
    land_picture(m, proj, urban_rings, park_rings).save(OUT / f'{name}.jpg', quality=90, dpi=(DPI, DPI))

    svg = [f'<svg xmlns="http://www.w3.org/2000/svg" width="{w:.2f}pt" height="{h:.2f}pt" '
           f'viewBox="0 0 {w:.2f} {h:.2f}"><defs><clipPath id="c"><rect width="{w:.2f}" height="{h:.2f}"/>'
           f'</clipPath></defs><g clip-path="url(#c)" fill="none" stroke-linecap="round" stroke-linejoin="round">']
    # the sea: each coastline chain runs east to west with the sea on its right, so it closes over the top edge
    big = 10 * (w + h)
    for chain in merge(coast, reverse_ok=False):
        pts = thin(project(chain))
        if chain[0] == chain[-1]:
            continue                                   # an island: no sea to close
        if not (pts[0][0] > w and pts[-1][0] < 0):
            print(f'AVISO (maps): {name}: a coastline does not cross the map from east to west', file=sys.stderr)
            continue
        ring = pts + [(pts[-1][0], -big), (pts[0][0], -big)]
        svg.append(f'<path d="{path_d(ring, True)}" fill="{WATER}"/>')
    for ring in waters:
        pts = project(ring)
        if area(pts) >= 4:
            svg.append(f'<path d="{path_d(thin(pts), True)}" fill="{WATER}"/>')
    for line, tunnel in rivers:
        for run in clip_runs(thin(project(line)), w, h):
            dash = ' stroke-dasharray="1.5 1.5"' if tunnel else ''
            svg.append(f'<path d="{path_d(run)}" stroke="{WATER}" stroke-width="{0.7 * widths:.2f}"{dash}/>')
    for ring in park_rings:
        for run in clip_runs(thin(ring), w, h):
            svg.append(f'<path d="{path_d(run)}" stroke="{PARK_EDGE}" stroke-width="0.6" '
                       f'stroke-dasharray="2.5 1.5"/>')
    for cls in reversed(list(ROAD)):
        width, colour = ROAD[cls]
        for line, tunnel in roads.get(cls, []):
            for run in clip_runs(thin(project(line)), w, h):
                dash = ' stroke-dasharray="2 1.5"' if tunnel else ''
                svg.append(f'<path d="{path_d(run)}" stroke="{colour}" stroke-width="{width * widths:.2f}"{dash}/>')
    for line, tunnel in rails:
        for run in clip_runs(thin(project(line)), w, h):
            d = path_d(run)
            if tunnel:
                svg.append(f'<path d="{d}" stroke="{INK}" stroke-width="0.6" stroke-dasharray="1 1.5"/>')
            else:
                svg.append(f'<path d="{d}" stroke="{INK}" stroke-width="1.3"/>'
                           f'<path d="{d}" stroke="#ffffff" stroke-width="0.6" stroke-dasharray="2.5 2.5"/>')
    svg.append('</g></svg>')
    (OUT / f'{name}.svg').write_text('\n'.join(svg), encoding='utf-8')
    write_projection(name, proj)
    print(f'  {name}: {proj.width:.1f} × {proj.height:.1f} pt, {proj.pt_per_km():.1f} pt/km, '
          f'south edge {proj.south:.4f}')


def write_projection(name, proj):
    """<map>.json: the projection the template places the frame, pins and names with."""
    (OUT / f'{name}.json').write_text(json.dumps({
        'west': proj.west, 'east': proj.east, 'north': proj.north, 'south': proj.south,
        'width': proj.width, 'height': proj.height, 'pt-per-km': proj.pt_per_km(),
    }, indent=1), encoding='utf-8')


def draw_blank(name, m):
    """Blank layers for a map whose data can't be downloaded: plain land, an empty SVG, the projection."""
    proj = Projection(m)
    w, h = proj.width, proj.height
    OUT.mkdir(parents=True, exist_ok=True)
    size = (round(w * DPI / 72), round(h * DPI / 72))
    Image.new('RGB', size, tuple(int(c) for c in LAND)).save(OUT / f'{name}.jpg', quality=90, dpi=(DPI, DPI))
    (OUT / f'{name}.svg').write_text(f'<svg xmlns="http://www.w3.org/2000/svg" width="{w:.2f}pt" height="{h:.2f}pt" '
                                     f'viewBox="0 0 {w:.2f} {h:.2f}"></svg>', encoding='utf-8')
    write_projection(name, proj)
    (OUT / f'{name}.blank').write_text('no OpenStreetMap data downloaded yet\n', encoding='utf-8')


def reachable():
    """Whether any Overpass server answers a tiny query, asked once each with a short timeout (no retries)."""
    query = urllib.parse.urlencode({'data': '[out:json][timeout:10];node(1);out ids;'}).encode()
    for server in OVERPASS:
        try:
            req = urllib.request.Request(server, data=query, headers={'User-Agent': UA})
            with urllib.request.urlopen(req, timeout=15) as r:
                json.loads(r.read())
                return True
        except (urllib.error.URLError, OSError, ValueError):
            continue
    return False


def main():
    maps = yaml.safe_load(CONFIG.read_text(encoding='utf-8'))
    newest = max(CONFIG.stat().st_mtime, Path(__file__).stat().st_mtime)
    online = None
    for name, m in maps.items():
        files = [OUT / f'{name}.{ext}' for ext in ('jpg', 'svg', 'json')]
        data = [OSM / f'{name}-{part}.json' for part in ('features', 'urban')]
        blank = OUT / f'{name}.blank'
        if all(f.exists() for f in files + data) and not blank.exists() and \
                min(f.stat().st_mtime for f in files) > max(newest, *(d.stat().st_mtime for d in data)):
            continue
        if not all(d.exists() for d in data):
            if online is None:
                online = os.environ.get('CARACAS_OFFLINE') != '1' and reachable()
            if not online:
                if not (blank.exists() and all(f.exists() for f in files)
                        and min(f.stat().st_mtime for f in files) > newest):
                    draw_blank(name, m)
                continue
        blank.unlink(missing_ok=True)
        draw(name, m)
    blank = [name for name in maps if (OUT / f'{name}.blank').exists()]
    if blank:
        print(f'AVISO (maps): blank, no OpenStreetMap data yet: {", ".join(blank)}', file=sys.stderr)


if __name__ == '__main__':
    main()
