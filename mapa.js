// Maps of the Caracas 2010 website, with Leaflet. Each page that has a map sets window.CARACAS before loading this
// script: { mode: "city" | "zone" | "place", el: element id, pins: [...], zones: {key: {name, colour}},
// types: {key: label}, labels: {...} }. A pin: {id, kind: "place" | "example", name, zone, type, lat, lng, url,
// sub, parent}. Places are filled pins in their zone's colour; «Ejemplo:» sites are white pins with a coloured edge.
(function () {
  "use strict";
  const C = window.CARACAS;
  if (!C || !window.L) return;

  // white glyphs drawn in a 12 × 12 box (place pins) or in the zone colour (example pins)
  const GLYPHS = {
    generic: '<circle cx="6" cy="6" r="3.4"/>',
    town: '<polygon points="6,0.8 11.6,5.6 9.8,5.6 9.8,11.2 2.2,11.2 2.2,5.6 0.4,5.6"/>',
    church: '<rect x="5" y="0.3" width="2" height="11.4"/><rect x="2" y="3" width="8" height="2"/>',
    danger: '<rect x="4.9" y="0.4" width="2.2" height="7.6" rx="1"/><circle cx="6" cy="10.4" r="1.4"/>',
    tower: '<path fill-rule="evenodd" d="M2.8 0.3h6.4v11.4H2.8z M4.2 2v1.6h1.2V2z M6.6 2v1.6h1.2V2z M4.2 5v1.6h1.2V5z M6.6 5v1.6h1.2V5z M4.2 8v1.6h1.2V8z M6.6 8v1.6h1.2V8z"/>',
    occult: '<path fill-rule="evenodd" d="M0.3 6Q6 -0.6 11.7 6Q6 12.6 0.3 6z M6 3.7a2.3 2.3 0 1 0 0.01 0z"/>',
    anomaly: '<polygon points="6,0 7.5,4.5 12,6 7.5,7.5 6,12 4.5,7.5 0,6 4.5,4.5"/>',
    archive: '<path fill-rule="evenodd" d="M1.2 1h9.6v10H1.2z M3 3.4v1.1h6V3.4z M3 5.6v1.1h6V5.6z M3 7.8v1.1h4V7.8z"/>',
    port: '<path fill="none" stroke-width="1.6" stroke-linecap="round" d="M6 3.4V11.2 M1.8 7.4Q2.4 11.2 6 11.2Q9.6 11.2 10.2 7.4 M3.6 5.4H8.4"/><circle cx="6" cy="2.1" r="1.5" fill="none" stroke-width="1.3"/>',
    airport: '<polygon points="6,0.3 7,4.4 11.7,7 11.7,8.1 7,6.9 6.8,9.9 8.4,11 8.4,11.7 6,11.1 3.6,11.7 3.6,11 5.2,9.9 5,6.9 0.3,8.1 0.3,7 5,4.4"/>',
  };
  const PIN_PATH = "M13 0C5.8 0 0 5.8 0 13c0 9.6 13 23 13 23s13-13.4 13-23C26 5.8 20.2 0 13 0z";

  function pinSvg(type, colour, isExample, size) {
    const glyph = GLYPHS[type] || GLYPHS.generic;
    const fill = isExample ? "#fff" : colour;
    const ink = isExample ? colour : "#fff";
    const w = size || 26, h = Math.round(w * 36 / 26);
    return '<svg xmlns="http://www.w3.org/2000/svg" width="' + w + '" height="' + h + '" viewBox="0 0 26 36">' +
      '<path d="' + PIN_PATH + '" fill="' + fill + '" stroke="' + (isExample ? colour : "#fff") + '" stroke-width="' +
      (isExample ? 2.2 : 1.6) + '"/>' +
      '<g transform="translate(7 7)" fill="' + ink + '" stroke="' + ink + '" stroke-width="0">' + glyph + '</g></svg>';
  }
  window.caracasPinSvg = pinSvg;

  function icon(p) {
    const colour = (C.zones[p.zone] || {}).colour || "#555";
    const ex = p.kind === "example";
    const w = ex ? 20 : 26, h = Math.round(w * 36 / 26);
    return L.divIcon({ className: "pin", html: pinSvg(p.type, colour, ex, w), iconSize: [w, h],
      iconAnchor: [w / 2, h], popupAnchor: [0, -h + 4] });
  }

  function esc(s) {
    return String(s).replace(/[&<>"]/g, c => ({ "&": "&amp;", "<": "&lt;", ">": "&gt;", '"': "&quot;" })[c]);
  }

  function popup(p) {
    const zone = (C.zones[p.zone] || {}).name || "";
    let html = '<div class="pop-title"><a href="' + esc(p.url) + '">' + esc(p.name) + "</a></div>";
    if (p.kind === "example") {
      html += '<div class="pop-sub">' + esc(C.labels.exampleIn) + " " + esc(p.parent) + "</div>";
    } else if (p.sub) {
      html += '<div class="pop-sub">' + esc(p.sub) + "</div>";
    }
    html += '<div class="pop-zone">' + esc(zone) + " · " + esc(C.types[p.type] || "") + "</div>";
    return html;
  }

  // keyless tiles: OpenStreetMap's own (also under a CSS filter for the dark style) and OpenTopoMap
  const OSM = '&copy; <a href="https://www.openstreetmap.org/copyright">OpenStreetMap</a>';
  const bases = {};
  bases[C.labels.light] = L.tileLayer("https://tile.openstreetmap.org/{z}/{x}/{y}.png", {
    maxZoom: 19, attribution: OSM });
  bases[C.labels.dark] = L.tileLayer("https://tile.openstreetmap.org/{z}/{x}/{y}.png", {
    maxZoom: 19, className: "tiles-dark", attribution: OSM });
  bases[C.labels.relief] = L.tileLayer("https://{s}.tile.opentopomap.org/{z}/{x}/{y}.png", {
    subdomains: "abc", maxZoom: 17,
    attribution: OSM + ', SRTM &middot; <a href="https://opentopomap.org">OpenTopoMap</a> (CC-BY-SA)' });

  const map = L.map(C.el, { scrollWheelZoom: C.mode === "city" });
  // ?base=Claro in the address picks a style; otherwise the last one chosen on this browser
  const saved = new URLSearchParams(location.search).get("base") ||
    (function () { try { return localStorage.getItem("caracas-base"); } catch (e) { return null; } })();
  (bases[saved] || bases[C.labels.light]).addTo(map);   // «Claro» unless another style was chosen (Jose)
  // the city map's filters take the top right corner; on the small maps the style switcher goes there
  L.control.layers(bases, null, { position: C.mode === "city" ? "topleft" : "topright" }).addTo(map);
  map.on("baselayerchange", e => {
    try { localStorage.setItem("caracas-base", e.name); } catch (err) { /* private mode */ }
  });
  L.control.scale({ imperial: false }).addTo(map);

  const markers = C.pins.map(p => {
    const m = L.marker([p.lat, p.lng], { icon: icon(p), title: p.name, riseOnHover: true,
      zIndexOffset: p.kind === "example" ? 0 : 500 });
    m.bindPopup(popup(p));
    m.pin = p;
    return m;
  });

  const bounds = L.latLngBounds(C.pins.map(p => [p.lat, p.lng]));
  if (C.pins.length === 1) map.setView(bounds.getCenter(), 15);
  else map.fitBounds(bounds, { paddingTopLeft: [30, 45], paddingBottomRight: [30, 15],
    maxZoom: C.mode === "place" ? 16 : 15 });

  if (C.mode !== "city") {
    markers.forEach(m => m.addTo(map));
    return;
  }

  // city map: filters by zone and type; «Ejemplo:» sites appear from zoom 14, when their box is ticked
  const EXAMPLE_ZOOM = 14;
  const state = { zones: new Set(Object.keys(C.zones)), types: new Set(Object.keys(C.types)), examples: true };

  function refresh() {
    const showEx = state.examples && map.getZoom() >= EXAMPLE_ZOOM;
    markers.forEach(m => {
      const p = m.pin;
      const on = state.zones.has(p.zone) && state.types.has(p.type) && (p.kind === "place" || showEx);
      if (on && !map.hasLayer(m)) m.addTo(map);
      if (!on && map.hasLayer(m)) map.removeLayer(m);
    });
  }

  const Panel = L.Control.extend({
    onAdd: function () {
      const div = L.DomUtil.create("div", "map-panel");
      let html = "<details open><summary>" + esc(C.labels.filters) + "</summary><h4>" + esc(C.labels.zones) + "</h4>";
      for (const [key, z] of Object.entries(C.zones)) {
        html += '<label><input type="checkbox" data-zone="' + key + '" checked><span class="swatch" style="background:' +
          z.colour + '"></span>' + esc(z.name) + "</label>";
      }
      html += "<h4>" + esc(C.labels.types) + "</h4>";
      for (const [key, label] of Object.entries(C.types)) {
        html += '<label><input type="checkbox" data-type="' + key + '" checked><span class="type-icon">' +
          pinSvg(key, "#555", false, 14) + "</span>" + esc(label) + "</label>";
      }
      html += '<h4>' + esc(C.labels.examples) + '</h4><label><input type="checkbox" data-examples checked>' +
        '<span class="type-icon">' + pinSvg("generic", "#555", true, 14) + "</span>" + esc(C.labels.showExamples) +
        "</label><p class=\"note\">" + esc(C.labels.note) + "</p></details>";
      div.innerHTML = html;
      L.DomEvent.disableClickPropagation(div);
      L.DomEvent.disableScrollPropagation(div);
      div.addEventListener("change", e => {
        const t = e.target;
        if (t.dataset.zone) t.checked ? state.zones.add(t.dataset.zone) : state.zones.delete(t.dataset.zone);
        else if (t.dataset.type) t.checked ? state.types.add(t.dataset.type) : state.types.delete(t.dataset.type);
        else if ("examples" in t.dataset) state.examples = t.checked;
        refresh();
      });
      return div;
    },
  });
  new Panel({ position: "topright" }).addTo(map);
  map.on("zoomend", refresh);
  refresh();
})();
