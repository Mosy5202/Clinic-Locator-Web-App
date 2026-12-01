import { ClinicCard, Loader, ErrorMessage, EmptyState, SuccessMessage, SearchForm, announce } from "../components.js";
import { DEFAULTS, MAP_DEFAULT } from "../config.js";
import { getClinics, getRoadDistances } from "../api.js";
import { createMap, createClinicLayer, createLocationLayer, createRouteLayer } from "../map.js";
import { initPage, isNarrow, renderLegend, checkLatLon, checkRadiusKm, outsideZomba, OUTSIDE_MSG, errorInfo, errorAnnouncement } from "./common.js";

initPage("index.html");
const $ = (id) => document.getElementById(id);
const resultsEl = $("results"), titleEl = $("results-title"), sheet = $("panel-results");
const state = { all: [], results: [], last: null, ctl: null, loadCtl: null, routeCtl: null, routeRequest: 0 };
renderLegend($("legend"));
if (isNarrow()) sheet.open = false; // phones: results sheet starts closed so it does not cover the search panel; it opens when a search runs

const form = SearchForm({ onSubmit: (v) => search(v), onReset: reset, onChange,
  onPlace: (p) => { geoMessage.textContent = ""; syncLocation(); map.setView([p.lat, p.lon], 13); search(form.get()); } }); // picking a place searches straight away
$("search-mount").append(form.el);

/* ----- use the visitor's device location ----- */
const locateButton = $("locate-near-me");
const locateLabel = $("locate-near-me-label");
const geoMessage = $("geo-msg");
let locating = false;

locateButton.addEventListener("click", () => {
  if (locating || formIsBusy()) return;
  geoMessage.textContent = "";
  if (!navigator.geolocation) {
    geoMessage.textContent = "Location services are not supported by this browser. Search for your village or tap the map instead.";
    announce(geoMessage.textContent);
    return;
  }

  locating = true;
  locateButton.disabled = true;
  locateLabel.textContent = "Getting your location...";
  geoMessage.textContent = "Please allow location access when your browser asks.";
  navigator.geolocation.getCurrentPosition(
    (position) => {
      const lat = position.coords.latitude;
      const lon = position.coords.longitude;
      form.setLocation(lat.toFixed(6), lon.toFixed(6), "Your current location");
      syncLocation();
      map.setView([lat, lon], 13);
      geoMessage.textContent = "Location found. Searching for the three nearest clinics...";
      locating = false;
      locateButton.disabled = false;
      locateLabel.textContent = "Find Clinics Near Me";
      search({ ...form.get(), mode: "nearest" });
    },
    (error) => {
      locating = false;
      locateButton.disabled = false;
      locateLabel.textContent = "Find Clinics Near Me";
      const message = error.code === error.PERMISSION_DENIED
        ? "Location permission was denied. Allow location access in your browser, or search for your village below."
        : error.code === error.POSITION_UNAVAILABLE
          ? "Your location is currently unavailable. Try again or search for your village below."
          : "We couldn't get your location in time. Please try again or search for your village below.";
      geoMessage.textContent = message;
      announce(message);
    },
    { enableHighAccuracy: true, timeout: 15000, maximumAge: 60000 }
  );
});

function formIsBusy() {
  return locateButton.disabled;
}

const map = createMap($("map"));
const clinicLayer = createClinicLayer(map);
const locLayer = createLocationLayer(map);
const routeLayer = createRouteLayer(map);
map.on("click", (e) => { state.routeRequest++; state.routeCtl && state.routeCtl.abort(); routeLayer.clear(); geoMessage.textContent = ""; form.clearErrors(); form.setLocation(e.latlng.lat.toFixed(6), e.latlng.lng.toFixed(6), "", "Point you tapped on the map"); syncLocation(); });
form.el.addEventListener("input", syncLocation);

function syncLocation() {
  const v = form.get(), ll = checkLatLon(v.lat, v.lon);
  if (!ll.ok) { locLayer.clear(); form.setWarning(""); return; }
  locLayer.set(ll.lat, ll.lon, 0);
  form.setWarning(outsideZomba(ll.lat, ll.lon) ? OUTSIDE_MSG : "");
}
function showInitial() {
  titleEl.textContent = "Results";
  resultsEl.replaceChildren(EmptyState({ title: "Ready to search", hint: "Search for your village, or tap the map, then press Find Clinics." }));
}
function showError(e, retry) {
  const i = errorInfo(e);
  resultsEl.replaceChildren(ErrorMessage({ message: i.message, offline: i.offline, onRetry: retry }));
  announce(errorAnnouncement(i));
}
async function loadClinics() {
  state.loadCtl && state.loadCtl.abort();
  const c = (state.loadCtl = new AbortController()), types = form.get().types;
  if (!types.length) { state.all = []; clinicLayer.set([], []); return; }
  try { state.all = await getClinics(types, c.signal); clinicLayer.set(state.all, state.results); }
  catch (e) { if (e.name !== "AbortError") showError(e, loadClinics); }
}
function validate(v) {
  const none = !v.lat && !v.lon; // nothing chosen yet: ask in plain words, not "latitude"
  const e = none ? { place: "Choose a place first: search for your village, or tap the map." } : { ...checkLatLon(v.lat, v.lon).errors };
  if (v.mode === "within") { const r = checkRadiusKm(v.radiusKm); if (r) e.radius = r; }
  if (!v.types.length) e.types = "Select at least one facility type.";
  return e;
}
function showErrors(e) {
  form.clearErrors();
  ["types", "radius", "lon", "lat", "place"].forEach((k) => e[k] && form.setFieldError(k, e[k])); // last call focuses the first invalid field
}
async function search(v) {
  state.routeRequest++; state.routeCtl && state.routeCtl.abort(); routeLayer.clear();
  const errs = validate(v);
  if (Object.keys(errs).length) { showErrors(errs); announce("Please fix the highlighted fields."); return; }
  form.clearErrors();
  const ll = checkLatLon(v.lat, v.lon);
  state.last = v; state.ctl && state.ctl.abort();
  const c = (state.ctl = new AbortController());
  form.setBusy(true); locLayer.set(ll.lat, ll.lon, 0); state.results = []; clinicLayer.set(state.all, []);
  if (outsideZomba(ll.lat, ll.lon)) form.setWarning(OUTSIDE_MSG);
  resultsEl.replaceChildren(Loader("Searching for clinics...", 3)); announce("Searching for clinics...");
  if (isNarrow()) { sheet.open = true; $("map").scrollIntoView({ block: "start", behavior: matchMedia("(prefers-reduced-motion: reduce)").matches ? "auto" : "smooth" }); } // phones: show the map above the results sheet
  try {
    // Rank clinics using road-network distances, not straight-line/Haversine distance.
    // Fetch the selected facility types, then measure each clinic from this origin.
    resultsEl.replaceChildren(Loader("Calculating road distances to clinics...", 3));
    const clinics = await getClinics(v.types, c.signal);
    if (c !== state.ctl) return;
    state.all = clinics;
    clinicLayer.set(state.all, []);
    const measured = await getRoadDistances({ lat: ll.lat, lon: ll.lon }, clinics, c.signal);
    if (c !== state.ctl) return;
    const data = v.mode === "nearest"
      ? measured.sort((a, b) => a.distance_m - b.distance_m).slice(0, DEFAULTS.count)
      : measured.filter((clinic) => clinic.distance_m <= Number(v.radiusKm) * 1000)
          .sort((a, b) => a.distance_m - b.distance_m);
    state.results = data;
    render(v, data, ll);
  } catch (e) {
    if (e.name === "AbortError") return;
    state.results = []; showError(e, () => search(state.last));
  } finally { if (c === state.ctl) form.setBusy(false); }
}

/* Draw the shortest-distance option returned by the OSRM road-routing service. */
async function routeToClinic(clinic) {
  if (!navigator.geolocation) {
    geoMessage.textContent = "Your browser does not support location services.";
    announce(geoMessage.textContent);
    return;
  }

  state.routeCtl && state.routeCtl.abort();
  const controller = new AbortController();
  state.routeCtl = controller;
  const requestId = ++state.routeRequest;
  geoMessage.textContent = `Getting your current location to route to ${clinic.name}...`;
  announce(geoMessage.textContent);

  navigator.geolocation.getCurrentPosition(async (position) => {
    if (requestId !== state.routeRequest) return;
    const start = [position.coords.latitude, position.coords.longitude];
    const destination = [Number(clinic.lat), Number(clinic.lon)];

    if (!Number.isFinite(destination[0]) || !Number.isFinite(destination[1])) {
      geoMessage.textContent = "This clinic does not have valid map coordinates.";
      announce(geoMessage.textContent);
      return;
    }

    geoMessage.textContent = `Finding the shortest available road route to ${clinic.name}...`;
    try {
      // OSRM expects longitude,latitude. Ask for alternatives and choose the
      // returned route with the smallest distance in metres.
      const url = `https://router.project-osrm.org/route/v1/driving/${start[1]},${start[0]};${destination[1]},${destination[0]}?alternatives=3&overview=full&geometries=geojson&steps=false`;
      const response = await fetch(url, { signal: controller.signal });
      if (!response.ok) throw new Error("The routing service is currently unavailable.");
      const result = await response.json();
      if (result.code !== "Ok" || !Array.isArray(result.routes) || !result.routes.length) {
        throw new Error("No road route could be found between your location and this clinic.");
      }

      const shortest = result.routes.reduce((best, candidate) =>
        candidate.distance < best.distance ? candidate : best
      );
      if (requestId !== state.routeRequest) return;

      const coordinates = shortest.geometry.coordinates.map(([lon, lat]) => [lat, lon]);
      routeLayer.show(start, destination, coordinates);
      const km = (shortest.distance / 1000).toFixed(1);
      geoMessage.textContent =
        `Starting point: Your current location\nDestination: ${clinic.name}\nRoute distance: ${km} km`;
      announce(`Route to ${clinic.name}. Distance ${km} kilometres.`);
    } catch (error) {
      if (error.name === "AbortError") return;
      geoMessage.textContent = error.message || "Unable to calculate a route. Please try again.";
      announce(geoMessage.textContent);
    }
  }, (error) => {
    if (requestId !== state.routeRequest) return;
    geoMessage.textContent = error.code === error.PERMISSION_DENIED
      ? "Location permission was denied. Allow location access to calculate a route."
      : error.code === error.POSITION_UNAVAILABLE
        ? "Your current location is unavailable. Please try again."
        : "We couldn't retrieve your location in time. Please try again.";
    announce(geoMessage.textContent);
  }, { enableHighAccuracy: true, timeout: 15000, maximumAge: 60000 });
}

function render(v, data, ll) {
  const n = data.length, within = v.mode === "within";
  titleEl.textContent = within ? `Clinics within ${v.radiusKm} km` : "Nearest Clinics (Top 3)";
  clinicLayer.set(state.all, data);
  if (within) locLayer.set(ll.lat, ll.lon, Number(v.radiusKm));
  if (!n) {
    const t = within ? `No clinics found within ${v.radiusKm} km.` : "No clinics found.";
    resultsEl.replaceChildren(EmptyState({ title: t, hint: within ? "Try a larger radius." : "Try another location or more facility types." }));
    announce(t + (within ? " Try a larger radius." : "")); return;
  }
  const near = v.place ? v.place : "your location";
  const msg = `Found ${n} clinic${n === 1 ? "" : "s"} near ${near}${within ? ` within ${v.radiusKm} km` : ""}.`;
  resultsEl.replaceChildren(
    Object.assign(document.createElement("ol"), { className: "card-list" }),
    SuccessMessage(msg));
  resultsEl.firstChild.append(...data.map((c, i) => ClinicCard(c, { rank: i + 1, onView: (x) => routeToClinic(x) })));
  announce(msg);
  map.fitBounds(L.latLngBounds([[ll.lat, ll.lon], ...data.map((d) => [d.lat, d.lon])]), { padding: [40, 40], maxZoom: 15 });
}
function onChange(kind) { // changing radius, mode or filters re-runs the last search
  if (kind === "location") { syncLocation(); return; }
  if (kind === "types") loadClinics();
  if (state.last) search({ ...form.get() });
}
function reset() {
  state.routeRequest++; state.routeCtl && state.routeCtl.abort(); routeLayer.clear(); geoMessage.textContent = "";
  state.ctl && state.ctl.abort(); state.last = null; state.results = [];
  locLayer.clear(); form.setBusy(false); showInitial(); map.setView(MAP_DEFAULT.center, MAP_DEFAULT.zoom);
  loadClinics(); announce("Search reset.");
}
showInitial(); loadClinics();
