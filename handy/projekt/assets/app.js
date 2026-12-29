const ZONE = Intl.DateTimeFormat().resolvedOptions().timeZone, QUICK = location.hash === "#quick";
const $ = s => document.querySelector(s), esc = s => String(s).replace(/[&<>"']/g, c => "&#" + c.charCodeAt(0) + ";");
// Im Browser (Test) springt ein Ersatz für den Android-Teil ein.
window.N ??= new Proxy({ load: () => window.TEST ?? localStorage.t ?? "{}", save: s => { localStorage.t = s; (window.SAVED ??= []).push(JSON.parse(s)); return true; }, version: () => "1.8", device: () => "Browser", link: () => window.LINK ?? "{}", notifOk: () => true, widgets: () => 0 }, { get: (o, k) => o[k] ?? ((...a) => { (window.CALLS ??= []).push([k, ...a]); return ""; }) });
const VER = N.version();
const P = { mic: "M12 3a3 3 0 0 1 3 3v5a3 3 0 0 1-6 0V6a3 3 0 0 1 3-3zM6 11a6 6 0 0 0 12 0M12 17v4", plus: "M12 5v14M5 12h14", check: "M5 12.5l4.5 4.5L19 7.5", left: "M14.5 6l-6 6 6 6", right: "M9.5 6l6 6-6 6", flag: "M6 21V4c5-2 7 2 12 0v9c-5 2-7-2-12 0", rep: "M4 11a8 8 0 0 1 14-4l2 2M20 4v5h-5M20 13a8 8 0 0 1-14 4l-2-2M4 20v-5h5", dev: "M3 5h11v8H3zM6 17h5M17 9h4v10h-4z" };
const ic = n => `<svg class="i" viewBox="0 0 24 24" aria-hidden="true"><path d="${P[n]}"/></svg>`;
const BASE = { v: 2, items: [], gone: {}, timer: { min: 25, end: null }, seen: "", opt: { notify: true, sound: true, allday: "09:00" } };
let S, OLD = new Map(), U = { view: "list", sel: null, filter: null, topic: null, sheet: null, edit: null, undo: null, busy: false, syncErr: "", tip: null, fb: { type: "Idee", area: [], rate: 0, quick: [], text: "", dev: true } };

const today = () => dayOf(Date.now(), ZONE);
// Abgehakt heißt abgeschlossen: Wiederholung und spätere Termine sind damit hinfällig. repWas merkt sie sich nur fürs Wiederöffnen
const finish = i => ({ ...i, done: true, doneDay: today(), snooze: undefined, repWas: i.rep ?? i.repWas, rep: null });
const reopen = i => ({ ...i, done: false, doneDay: undefined, rep: i.rep ?? i.repWas ?? null, repWas: undefined });
// Nur dieser Termin ist erledigt, die Wiederholung läuft weiter
const nextTime = i => ({ ...advance({ ...i, rep: i.rep ?? i.repWas, doneDay: today() }), doneDay: undefined, repWas: undefined, snooze: undefined });
const roll = i => (i.done && i.rep ? { ...i, repWas: i.rep, rep: null } : i), live = () => S.items.map(roll);
const isDue = i => i.day !== null && (i.time !== null ? i.time <= Date.now() : i.day < today());
const clock = t => new Date(t).toLocaleTimeString("de-DE", { hour: "2-digit", minute: "2-digit" });
const when = i => { if (i.day === null) return ""; const n = i.day - today(); return (n === 0 ? "heute" : n === 1 ? "morgen" : n === -1 ? "gestern" : sayDay(i.day, { weekday: "short", day: "numeric", month: "numeric" })) + (i.time !== null ? " " + clock(i.time) : ""); };
const sorted = () => live().sort((a, b) => (a.day ?? 1e9) - (b.day ?? 1e9) || (a.time ?? 0) - (b.time ?? 0) || !!b.flag - !!a.flag || b.id - a.id);
const iso = d => new Date(d * DAY).toISOString().slice(0, 10), fromIso = s => Math.round(Date.parse(s + "T00:00:00Z") / DAY), hm = s => { const [h, m] = s.split(":"); return h * 60 + +m; };
const fresh = () => Date.now() * 1000 + Math.floor(Math.random() * 1000);
const plain = i => { const { u, ...r } = i; return JSON.stringify(r, Object.keys(r).sort()); };

function read() {
  let d = {}; try { d = JSON.parse(N.load() || "{}"); } catch (e) { /* leer anfangen */ }
  S = { ...structuredClone(BASE), ...d, opt: { ...BASE.opt, ...d.opt }, timer: { ...BASE.timer, ...d.timer } };
  split((S.items ?? []).map(i => ({ day: null, time: null, rep: null, topic: "sonst", done: false, ...i })));
  OLD = new Map([...S.items, ...S.cats, ...(S.learn ? [S.learn] : [])].map(i => [i.id, i]));
}
// Jede Änderung bekommt einen Zeitstempel, jede gelöschte Aufgabe einen Vermerk. Daran erkennt der Abgleich, was neuer ist.
function save() {
  const now = Date.now(), ids = new Set();
  const all = joined().map(i => { ids.add(i.id); const o = OLD.get(i.id); if (o && plain(roll(o)) === plain(i)) return i; const u = Math.max(now, (o?.u ?? 0) + 1, (S.gone[i.id] ?? 0) + 1); delete S.gone[i.id]; return { ...i, u }; });
  split(all);
  for (const id of OLD.keys()) if (!ids.has(id)) S.gone[id] = Math.max(now, (OLD.get(id).u ?? 0) + 1);
  OLD = new Map(all.map(i => [i.id, i]));
  if (!N.save(asJson())) toast("Speichern hat nicht geklappt.");
}
const done = () => { save(); draw(); };
function toast(t) { const e = $("#toast"); e.textContent = t; e.classList.add("show"); clearTimeout(toast.t); toast.t = setTimeout(() => e.classList.remove("show"), 3200); }
function keep(text) { U.undo = { text, items: structuredClone(S.items) }; clearTimeout(keep.t); keep.t = setTimeout(() => { U.undo = null; undoBar(); }, 7000); }
function undoBar() { $("#bar").hidden = !U.undo; if (U.undo) $("#bar").innerHTML = `<span>${U.undo.text}</span>${U.undo.next ? `<button data-a="next" data-id="${U.undo.next}">Nur diesmal</button>` : ""}<button data-a="undo">Rückgängig</button>`; }
const change = (id, fn) => { S.items = live().map(i => (i.id === id ? fn(i) : i)); };
function make(text) {
  const hit = named(text), topic = U.topic ?? guess(text); if (hit?.text) text = hit.text;
  const url = text.split(/\s+/).find(w => /^https?:\/\//i.test(w)) ?? null, words = url ? text.replace(url, " ").trim() || url.replace(/^https?:\/\//i, "").split("/")[0] : text, p = parse(words, Date.now(), ZONE);
  return { id: fresh(), ...p, text: p.text.slice(0, 500), day: p.day ?? (U.view === "cal" ? U.sel ?? today() : null), url, topic, done: false };
}

const chip = (a, v, n, on, more = "") => `<button class="chip ${on ? "on" : ""}" aria-pressed="${!!on}" data-a="${a}" data-v="${v}">${more}${n}</button>`;
const pt = id => `<span class="pt ${id}" style="${hue(id)}"></span>`;
const row = i => { const late = !i.done && isDue(i); return `<div class="item ${i.topic} ${i.done ? "done" : ""}" style="${hue(i.topic)}"><button class="tick" data-a="toggle" data-id="${i.id}" aria-label="${i.done ? "Wieder öffnen" : "Erledigt"}: ${esc(i.text)}"><i>${i.done ? ic("check") : ""}</i></button><button class="bd" data-a="edit" data-id="${i.id}"><div class="n">${esc(i.text)}</div><div class="p ${late ? "late" : ""}">${i.flag ? ic("flag") : ""}${i.rep ? ic("rep") : ""}${nameOf(i.topic)}${i.day !== null ? " · " + when(i) : ""}</div></button>${i.done ? `<button class="chip" data-a="ack" data-id="${i.id}">Quittieren</button>` : ""}</div>`; };
const group = (t, l, c = "", more = "") => (l.length ? `<div class="sec"><h2 class="${c}"><span>${t}</span>${more}</h2>${l.map(row).join("")}</div>` : "");
const TIPS = ["Schreib den Termin einfach mit: „morgen 18 Uhr“.", "„Jeden Montag Backup“ kommt von selbst wieder.", "„Wichtig“ im Satz setzt eine Fahne.", "Mit dem Plus stellst du Kalender, Timer und Vorwarnung gleich mit ein.", "Halte den Startbildschirm gedrückt, dann findest du mein Widget.", "Text aus anderen Apps kannst du über Teilen an mich schicken."];
function list() {
  const all = sorted(), t = today(), shown = all.filter(i => !U.filter || i.topic === U.filter), open = shown.filter(i => !i.done), late = open.filter(isDue), rest = open.filter(i => !isDue(i)), day = (a, b) => rest.filter(i => i.day !== null && i.day - t >= a && i.day - t <= b), left = all.filter(i => !i.done), due = left.filter(isDue).length, now = left.filter(i => i.day === t && !isDue(i)).length, h = new Date().getHours();
  $("#merki").setAttribute("class", (due ? "wait" : h >= 22 || h < 6 ? "sleepy" : !left.length || !now ? "happy" : "") + (U.poke ? " poke" : ""));
  $("#sayT").textContent = left.length ? left.length + " offen" : "Alles frei";
  $("#sayS").textContent = U.tip ?? (due ? (due === 1 ? "Eine Sache ist fällig." : due + " Sachen sind fällig.") : now ? "Heute noch " + now + "." : left.length ? "Heute steht nichts mehr an." : "Sag mir, was du nicht vergessen willst.");
  $("#list").innerHTML = (all.length ? `<div class="chips row">${chip("filter", "", `Alle<b>${left.length}</b>`, !U.filter)}${TOPICS.map(([id, n]) => chip("filter", id, `${esc(n)}<b>${left.filter(i => i.topic === id).length}</b>`, U.filter === id, pt(id))).join("")}<button class="chip" data-a="catnew" aria-label="Neue Kategorie">+</button></div>${U.filter ? `<div class="chips" style="margin-top:8px"><button class="chip" data-a="catedit" data-v="${U.filter}">${esc(nameOf(U.filter))} bearbeiten</button></div>` : ""}` : "")
    + (shown.length ? group("Fällig", late, "late") + group("Heute", day(0, 0)) + group("Morgen", day(1, 1)) + group("Nächste 7 Tage", day(2, 7)) + group("Später", day(8, 1e6)) + group("Ohne Termin", rest.filter(i => i.day === null)) + group("Erledigt", shown.filter(i => i.done), "", `<button data-a="ackall">Alle quittieren</button>`)
    : `<div class="empty">${all.length ? "In diesem Thema ist nichts offen." : "Zum Beispiel „APK testen morgen 18 Uhr“ oder „jeden Montag Backup prüfen“. Termin, Wiederholung und Thema erkenne ich selbst."}</div>`);
}
function cal() {
  const sel = U.sel ?? today(), p = partsOf(sel), first = weekOf(dayAt(p.year, p.month, 1))[0], weeks = Math.ceil((dayAt(p.year, p.month + 1, 1) - first) / 7), by = {};
  for (const i of sorted()) if (i.day !== null && !i.done) (by[i.day] ??= []).push(i);
  let h = `<div class="calh"><b>${sayDay(sel, { month: "long", year: "numeric" })}</b><button class="ring-btn" data-a="month" data-v="-1" aria-label="Voriger Monat">${ic("left")}</button><button class="ring-btn" data-a="month" data-v="1" aria-label="Nächster Monat">${ic("right")}</button></div><div class="cal">` + weekOf(first).map(d => `<div class="wd">${sayDay(d, { weekday: "short" }).replace(".", "")}</div>`).join("");
  for (let d = first; d < first + weeks * 7; d++) { const l = by[d] ?? [], q = partsOf(d); h += `<button class="day ${q.month !== p.month ? "off" : ""} ${d === today() ? "today" : ""} ${d === sel ? "sel" : ""}" data-a="day" data-v="${d}" aria-label="${sayDay(d, { day: "numeric", month: "long" })}, ${l.length} offen"><em>${q.n}</em><span>${l.slice(0, 3).map(i => `<u class="${i.topic}" style="${hue(i.topic)}"></u>`).join("")}</span></button>`; }
  const l = sorted().filter(i => i.day === sel);
  $("#cal").innerHTML = h + `</div><div class="sec"><h2><span>${sayDay(sel, { weekday: "long", day: "numeric", month: "long" })}</span>${sel !== today() ? `<button data-a="now">Heute</button>` : ""}</h2>${l.length ? l.map(row).join("") : `<p class="note">Nichts geplant.</p>`}<div id="qcal"></div></div>`;
}
function timer() {
  const t = S.timer, run = t.end && t.end > Date.now(), over = t.end && !run, left = run ? t.end - Date.now() : 0, part = run ? left / (t.min * 60000) : over ? 0 : Math.min(1, t.min / 60), C = 2 * Math.PI * 47, sec = Math.ceil(left / 1000), h = Math.floor(sec / 3600), two = n => String(n).padStart(2, "0");
  $("#timer").innerHTML = `<div class="tm"><div class="dial"><svg viewBox="0 0 100 100"><circle cx="50" cy="50" r="47"/>${part > 0 ? `<circle class="pr" cx="50" cy="50" r="47" stroke-dasharray="${part * C} ${C}"/>` : ""}</svg><div><strong>${run ? (h ? h + ":" : "") + two(Math.floor(sec / 60) % 60) + ":" + two(sec % 60) : over ? "Fertig" : t.min}</strong>${run ? "bis " + clock(t.end) : over ? "seit " + clock(t.end) : t.min === 1 ? "Minute" : "Minuten"}</div></div>`
    + (run ? `<button class="btn big solid" data-a="tstop">Stopp</button><div class="chips"><button class="chip" data-a="tmore">+5 Minuten</button></div>` : `<button class="btn big solid" data-a="tstart">${over ? "Nochmal" : "Start"}</button><div class="chips">${[5, 10, 15, 25, 45, 60].map(n => chip("tset", n, n, n === t.min)).join("")}</div><div class="chips"><button class="chip" data-a="tby" data-v="-1">−1</button><button class="chip" data-a="tby" data-v="1">+1</button></div>`) + `</div>`;
}
const sw = (k, on, t, s) => `<label class="set"><div class="l">${t}<small>${s}</small></div><span class="sw"><input type="checkbox" data-c="${k}" ${on ? "checked" : ""}><span></span></span></label>`;
const act = (a, t, s, n) => `<div class="set"><div class="l">${t}<small>${s}</small></div><button class="btn" data-a="${a}">${n}</button></div>`;
const sec = (t, h) => `<div class="sec-t">${t}</div>${h}`;
const LK = () => JSON.parse(N.link() || "{}"), ago = t => { const m = Math.floor((Date.now() - t) / 60000); return m < 1 ? "gerade eben" : m < 60 ? "vor " + m + " Min" : dayOf(t, ZONE) === today() ? "heute " + clock(t) : when({ day: dayOf(t, ZONE), time: t }); };
function settings() {
  const o = S.opt, l = LK(), ok = N.notifOk();
  $("#settings").innerHTML = sec("Abgleich", act("sync", l.code ? "Abgleich mit dem PC" : "Mit dem PC verbinden", l.code ? (l.error ? esc(l.error) : "Zuletzt " + (l.last ? ago(l.last) : "noch nicht")) : "Gleiche Liste auf Handy und Laptop", l.code ? "Ansehen" : "Einrichten"))
    + sec("Erinnern", act("notif", "Benachrichtigungen", ok ? "Erlaubt" : "Nicht erlaubt, MerkWerk kann dich nicht erinnern", ok ? "Ändern" : "Erlauben") + sw("notify", o.notify, "Aufgaben melden", "Zur eingestellten Uhrzeit") + sw("sound", o.sound, "Ton und Vibration", "Aus heißt: still in der Leiste") + `<div class="set"><div class="l">Aufgaben ohne Uhrzeit<small>Um diese Zeit melden. Leer heißt: nicht melden</small></div><input type="time" data-c="allday" aria-label="Zeit für Aufgaben ohne Uhrzeit" value="${o.allday}"></div>` + act("try", "Probe", "Zeigt eine Benachrichtigung mit Ton", "Testen"))
    + sec("Kategorien", TOPICS.map(([id, n]) => `<div class="set"><div class="l">${pt(id)}${esc(n)}<small class="cut">${esc(catOf(id)?.words || (id === "sonst" ? "Alles, was sonst nirgends passt" : /^(ki|apps)$/.test(id) ? "Wird von selbst erkannt" : "Ohne Stichwörter"))}</small></div><button class="btn" data-a="catedit" data-v="${id}">Ändern</button></div>`).join("") + act("catnew", "Eigene Kategorie", "Name, Farbe und Stichwörter", "Anlegen"))
    + sec("Widget", act("pin", "Auf den Startbildschirm", N.widgets() ? "Widget ist aktiv" : "Liste mit Haken, Mikrofon und Plus", "Hinzufügen"))
    + sec("Sicherung", act("export", "Sicherung speichern", "Ordner und Namen wählst du im nächsten Schritt", "Speichern") + act("import", "Sicherung laden", "Auch Dateien vom PC. Vorhandenes bleibt", "Laden"))
    + sec("Updates", act("store", "Über Google Play", "Neue Versionen kommen automatisch. Installiert ist " + VER, "Ansehen"))
    + sec("Info und Hilfe", act("intro", "Einführung und Neuigkeiten", "Was MerkWerk kann", "Ansehen") + act("fb", "Feedback", "Lob, Fehler, Idee oder Frage", "Schreiben") + act("priv", "Datenschutz", "Was wo gespeichert wird", "Lesen")) + `<div class="foot">MerkWerk ${VER}<br>${esc(N.device())}</div>`;
}

// Formular für neue und vorhandene Aufgaben. Beim Anlegen liegt die Aufgabe als Entwurf in U.draft, bis „Speichern“ kommt.
const LEADS = [[0, "Pünktlich"], [5, "5 Min vorher"], [10, "10 Min vorher"], [15, "15 Min vorher"], [30, "30 Min vorher"], [60, "1 Std vorher"], [120, "2 Std vorher"], [1440, "1 Tag vorher"], [2880, "2 Tage vorher"], [10080, "1 Woche vorher"]];
const NAGS = [[0, "Einmal melden"], [5, "Alle 5 Min"], [10, "Alle 10 Min"], [15, "Alle 15 Min"], [30, "Alle 30 Min"], [60, "Jede Stunde"]], NAG_MAX = 12, TIMERS = [5, 10, 15, 30, 45, 60];
const cur = () => (U.sheet === "neu" ? U.draft : live().find(x => x.id === U.edit));
const said = t => { const n = dayOf(t, ZONE) - today(); return (n === 0 ? "heute" : n === 1 ? "morgen" : sayDay(dayOf(t, ZONE), { weekday: "short", day: "numeric", month: "numeric" })) + " um " + clock(t); };
// Sagt in einem Satz, wann es klingelt. Rechnet wie Core.alarms im Android-Teil.
function rings(i) {
  if (i.timer) return `Klingelt ${i.timer} ${i.timer === 1 ? "Minute" : "Minuten"} nach dem Speichern.` + (i.nag ? ` Danach ${NAGS.find(n => n[0] === i.nag)[1].replace(/^./, c => c.toLowerCase())}, bis du sie abhakst.` : "");
  if (i.done) return "Abgeschlossen. Es meldet sich nichts mehr."; if (i.day === null) return "Ohne Termin meldet sich MerkWerk nicht.";
  if (!S.opt.notify) return "Aufgaben melden ist in den Einstellungen ausgeschaltet.";
  if (i.time === null && !S.opt.allday) return "Ohne Uhrzeit wird nicht gemeldet, so ist es in den Einstellungen gewählt.";
  const t = i.time ?? at(i.day, hm(S.opt.allday)), all = [i.lead ? t - i.lead * 60000 : 0, t].filter(x => x > Date.now());
  if (!all.length) return "Dieser Zeitpunkt ist schon vorbei.";
  return "Meldet sich " + all.map(said).join(" und ") + "." + (i.nag ? ` Danach ${NAGS.find(n => n[0] === i.nag)[1].replace(/^./, c => c.toLowerCase())}, bis du sie abhakst, höchstens ${NAG_MAX}-mal.` : "");
}
function pick(i) {
  const m = U.month ?? i.day ?? today(), p = partsOf(m), first = weekOf(dayAt(p.year, p.month, 1))[0], weeks = Math.ceil((dayAt(p.year, p.month + 1, 1) - first) / 7);
  let h = `<div class="calh mini"><b>${sayDay(m, { month: "long", year: "numeric" })}</b><button class="ring-btn" data-a="fmonth" data-v="-1" aria-label="Voriger Monat">${ic("left")}</button><button class="ring-btn" data-a="fmonth" data-v="1" aria-label="Nächster Monat">${ic("right")}</button></div><div class="cal mini">` + weekOf(first).map(d => `<div class="wd">${sayDay(d, { weekday: "short" }).replace(".", "")}</div>`).join("");
  for (let d = first; d < first + weeks * 7; d++) { const q = partsOf(d); h += `<button class="day ${q.month !== p.month ? "off" : ""} ${d === today() ? "today" : ""} ${d === i.day ? "sel" : ""}" data-a="fday" data-v="${d}" aria-pressed="${d === i.day}" aria-label="${sayDay(d, { weekday: "long", day: "numeric", month: "long" })}"><em>${q.n}</em></button>`; }
  return h + "</div>";
}
const selo = (k, name, list, v) => `<div class="fl"><span>${name}</span><select data-c="${k}" aria-label="${name}">${list.map(([x, n]) => `<option value="${x}" ${x === v ? "selected" : ""}>${n}</option>`).join("")}</select></div>`;
function formBody(i) {
  const neu = i === U.draft, has = i.day !== null, w = U.when;
  return `<div class="fb-l">Wann?</div><div class="chips">${[["0", "Heute"], ["1", "Morgen"], ["7", "In 1 Woche"]].map(([v, n]) => chip("plan", v, n, !i.timer && i.day === today() + +v)).join("")}${chip("fwhen", "cal", "Kalender", w === "cal")}${chip("fwhen", "timer", i.timer ? "Timer " + i.timer + " Min" : "Timer", w === "timer" || i.timer)}${chip("plan", "", "Ohne Termin", !i.timer && !has)}</div>
    ${w === "cal" ? pick(i) : ""}${w === "timer" ? `<div class="tpick"><div class="chips">${TIMERS.map(n => chip("ftimer", n, n + " Min", i.timer === n)).join("")}</div><div class="fl"><span>Andere Dauer in Minuten</span><input type="number" inputmode="numeric" min="1" max="1440" data-c="ftimer" aria-label="Andere Dauer in Minuten" value="${i.timer && !TIMERS.includes(i.timer) ? i.timer : ""}" placeholder="20"></div></div>` : ""}
    ${i.timer ? "" : `<div class="fl first"><span>Tag</span><button class="btn" data-a="fwhen" data-v="cal">${has ? sayDay(i.day, { weekday: "short", day: "numeric", month: "long" }) : "Wählen"}</button></div><div class="fl"><span>Uhrzeit</span><span class="tz">${i.time !== null ? `<button class="muted" data-a="fnotime">Entfernen</button>` : ""}<input type="time" data-c="time" aria-label="Uhrzeit" value="${i.time !== null ? clock(i.time) : ""}"></span></div>`}
    <div class="fb-l">Erinnerung</div>${i.timer ? "" : selo("lead", "Vorher erinnern", LEADS, i.lead ?? 0)}${selo("nag", "Nachhaken", NAGS, i.nag ?? 0)}${i.timer ? "" : selo("rep", "Wiederholen", REPS, i.rep ?? "")}<p class="note" role="status">${rings(i)}</p>${!neu && !i.done && i.rep ? `<div class="chips"><button class="btn" data-a="next">Nur diesmal erledigt</button></div>` : ""}
    <label class="fl"><span>Wichtig</span><span class="sw"><input type="checkbox" data-c="flag" ${i.flag ? "checked" : ""}><span></span></span></label><div class="fb-l">Kategorie</div><div class="chips">${TOPICS.map(([v, n]) => chip("topic", v, esc(n), i.topic === v, pt(v))).join("")}<button class="chip" data-a="catnew" data-v="task" aria-label="Neue Kategorie">+</button></div>
    <div class="chips fend">${neu ? `<button class="btn" data-a="close">Abbrechen</button>` : `<button class="btn" data-a="del">Löschen</button>`}${!neu && i.url ? `<button class="btn" data-a="link">Link öffnen</button>` : ""}<button class="btn solid" data-a="${neu ? "fsave" : "close"}">${neu ? "Speichern" : "Fertig"}</button></div>`;
}
const form = i => `<textarea data-c="text" rows="2" maxlength="500" aria-label="Text" placeholder="Was willst du dir merken?">${esc(i === U.draft ? i.raw : i.text)}</textarea><div id="fBody">${formBody(i)}</div>`;
const bodyOnly = () => { const i = cur(), b = $("#fBody"); if (i && b) b.innerHTML = formBody(i); };
// Liest den Text des Entwurfs. Was von Hand gewählt wurde, bleibt.
function readDraft(raw) {
  const d = U.draft, p = make(raw || " "); d.raw = raw; d.text = p.text; d.url = p.url;
  if (!d.own.when) Object.assign(d, { day: p.day, time: p.time, rep: p.rep });
  if (!d.own.flag) d.flag = p.flag;
  if (!d.own.topic) d.topic = raw.trim() ? p.topic : U.filter ?? "sonst";
}
function startDraft(raw) {
  U.draft = { id: fresh(), text: "", raw: "", url: null, day: null, time: null, rep: null, flag: false, topic: "sonst", done: false, own: {} };
  if (U.topic) { U.draft.topic = U.topic; U.draft.own.topic = true; }
  U.when = null; U.month = null; readDraft(raw); open("neu");
  if (!raw) $("#sheet textarea").focus();
}

// Fenster von unten
const REPS = [["", "Nie"], ["day", "Jeden Tag"], ["week", "Jede Woche"], ["month", "Jeden Monat"]];
const SHEET = {
  edit: () => { const i = live().find(x => x.id === U.edit); return i ? ["Aufgabe", form(i)] : null; },
  neu: () => (U.draft ? ["Neue Erinnerung", form(U.draft)] : null),
  cat: () => { const f = U.cat; return [f.key ? "Kategorie" : "Neue Kategorie", `${f.err ? `<p class="note bad" role="alert">${f.err}</p>` : ""}<input class="txt low" data-c="catname" aria-label="Name" placeholder="Name, zum Beispiel Garten" maxlength="20" autocomplete="off" value="${esc(f.name)}"><div class="fb-l">Farbe</div><div class="hues">${f.fixed ? `<button class="${f.color ? "" : "on"}" style="--c:var(--${f.key})" data-a="cathue" data-v="" aria-label="Ursprüngliche Farbe" aria-pressed="${!f.color}"></button>` : ""}${HUES.map((h, n) => `<button class="${h === f.color ? "on" : ""}" style="--c:${h}" data-a="cathue" data-v="${h}" aria-label="Farbe ${n + 1}" aria-pressed="${h === f.color}"></button>`).join("")}</div><div class="fb-l">Stichwörter <span class="muted">(optional)</span></div><textarea rows="4" data-c="catwords" aria-label="Stichwörter" maxlength="600" placeholder="rasen, hecke, gießen">${esc(f.words)}</textarea><div class="chips" style="margin-top:10px"><button class="chip" data-a="catfill">Automatisch füllen</button>${f.ask ? `<button class="chip" data-a="catask">Claude fragen</button>` : ""}</div>${f.note ? `<p class="note" role="status">${f.note}</p>` : ""}<p class="note">Kommt eins davon im Text vor, landet die Aufgabe hier. Ordnest du eine Aufgabe von Hand zu, merkt sich MerkWerk ihre Wörter.</p>${f.sure ? `<p class="note bad">Beim Löschen wandern die Aufgaben zu ${esc(nameOf("sonst"))}.</p>` : ""}<div class="chips" style="margin-top:16px">${f.key && f.key !== "sonst" ? `<button class="btn" data-a="catdel">${f.sure ? "Wirklich löschen" : "Löschen"}</button>` : ""}<button class="btn solid" style="margin-left:auto" data-a="catsave">Speichern</button></div>`]; },
  sync: () => { const l = LK(), bad = U.syncErr ? `<p class="note bad" role="alert">${esc(U.syncErr)}</p>` : "";
    const denied = U.denied ? `<button class="btn wide" data-a="appset">Kamera erlauben</button>` : "";
    if (l.code && !U.busy) return ["Abgleich", `<p class="note">${l.error ? esc(l.error) : "Zuletzt abgeglichen " + (l.last ? ago(l.last) : "noch nicht") + "."} Damit beide dieselbe Liste zeigen, muss am PC derselbe Code stehen.</p>${bad}<div class="code">${l.code.match(/.{5}/g).join(" ")}</div><p class="note">Steht am PC ein anderer? Dann scanne dort den QR-Code. Deine Aufgaben von hier kommen mit.</p><button class="btn solid wide" data-a="scan">QR-Code vom PC scannen</button>${denied}<div class="chips" style="margin-top:14px"><button class="btn" data-a="syncnow">Jetzt abgleichen</button><button class="btn" data-a="unlink">Trennen</button></div>${U.ask ? `<p class="note">Beim Trennen bleiben die Aufgaben auf dem Handy. Der Speicher im Netz kann bleiben, falls der PC ihn noch nutzt.</p><div class="chips"><button class="btn" data-a="unlinkgo" data-v="">Nur dieses Handy</button><button class="btn" data-a="unlinkgo" data-v="1">Überall löschen</button></div>` : ""}`];
    return ["Abgleich", `<p class="note">Am PC in MerkWerk: Einstellungen, Abgleich mit dem Handy, QR-Code erstellen. Den scannst du hier. Deine Aufgaben werden verschlüsselt, bevor sie das Gerät verlassen.</p>${bad}<button class="btn solid wide" data-a="scan" ${U.busy ? "disabled" : ""}>${U.busy ? "Verbinde …" : "QR-Code scannen"}</button>${denied}<div class="fb-l" style="margin-top:28px">Ohne Kamera</div><input class="txt" id="code" aria-label="Kopplungscode" autocomplete="off" autocapitalize="characters" maxlength="30" placeholder="Code vom PC eingeben" value="${esc(U.code ?? "")}"><div class="chips" style="margin-top:14px"><button class="btn" data-a="linkuse" ${U.busy ? "disabled" : ""}>Verbinden</button></div>`]; },
  fb: () => { const f = U.fb; return ["Feedback", `<div class="fb-l">Worum geht es?</div><div class="chips">${["Lob", "Fehler", "Idee", "Frage"].map(n => chip("ftype", n, n, f.type === n)).join("")}</div><div class="fb-l">Welcher Bereich?</div><div class="chips">${["Liste", "Kategorien", "Kalender", "Timer", "Widget", "Erinnerungen", "Sprache", "Abgleich", "Design", "Sonstiges"].map(n => chip("farea", n, n, f.area.includes(n))).join("")}</div>
    <div class="fb-l">Wie gefällt dir MerkWerk?</div><div class="rate">${[1, 2, 3, 4, 5].map(n => `<button class="${n <= f.rate ? "on" : ""}" data-a="frate" data-v="${n}" aria-label="${n} von 5"></button>`).join("")}</div><div class="fb-l">Schnellauswahl</div><div class="chips">${["Erinnerung kam nicht", "Termin falsch erkannt", "Widget zeigt Altes", "Abgleich hängt", "Schrift zu klein"].map(n => chip("fquick", n, n, f.quick.includes(n))).join("")}</div>
    <div class="fb-l">Deine Nachricht <span class="muted">(optional)</span></div><textarea rows="3" data-c="fbtext" aria-label="Nachricht" placeholder="Was ist dir aufgefallen?">${esc(f.text)}</textarea><label class="set fb-dev"><div class="l">Geräteinfos anhängen<small>MerkWerk ${VER}, ${esc(N.device())}</small></div><span class="sw"><input type="checkbox" data-c="fbdev" ${f.dev ? "checked" : ""}><span></span></span></label><button class="btn solid wide" data-a="fsend">Per Messenger teilen</button>`]; },
  priv: () => ["Datenschutz", `<div class="ds"><p>Deine Aufgaben liegen auf diesem Handy. Ohne Abgleich verlassen sie es nicht.</p><h4>Mit Abgleich</h4><p>Sie werden auf dem Gerät verschlüsselt und so in einer Datenbank in der EU abgelegt. Den Schlüssel haben nur Geräte mit deinem Code. Sichtbar sind dort nur Anzahl und Zeitpunkt der Änderungen.</p><h4>Spracheingabe</h4><p>Das Zuhören übernimmt die Spracherkennung deines Handys, meist die von Google.</p><h4>Kamera</h4><p>Nur zum Scannen des QR-Codes. Es wird kein Bild gespeichert.</p><h4>Updates</h4><p>Kommen über Google Play. MerkWerk selbst sucht nicht danach.</p><h4>Fremde Bausteine</h4><p>ZXing (Apache-Lizenz 2.0) liest den QR-Code, die Schrift ist Manrope (SIL Open Font License).</p></div>`],
};
function sheet() {
  const s = U.sheet && SHEET[U.sheet](); if (!s) U.sheet = null;
  $("#sheet").hidden = !s; if (!s) { $("#sheetB").innerHTML = ""; return; }
  $("#sheetT").textContent = s[0]; $("#sheetB").innerHTML = s[1];
}
const open = n => { U.sheet = n; sheet(); $("#sheet .sheet-in").scrollTop = 0; };

// Einführung und Neuigkeiten
const NOTE = "M34 24h38l22 22v44a8 8 0 0 1-8 8H34a8 8 0 0 1-8-8V32a8 8 0 0 1 8-8z";
const NEWS = [
  { v: "", tag: "Willkommen", t: "Merken, planen, abhaken", p: "Liste, Kalender und Timer in einer App. Mit Widget für den Startbildschirm und echten Erinnerungen.", a: `<path d="${NOTE}"/><path d="M44 66l12 12 22-26"/><circle class="fa pulse" cx="94" cy="28" r="5"/>` },
  { v: "", tag: "Schreiben", t: "Schreib, wie du denkst", p: "„APK testen morgen 18 Uhr“, „jeden Montag Backup prüfen“, „wichtig“. Termin, Wiederholung und Thema erkennt MerkWerk selbst.", a: `<path class="m" d="M18 44h84M18 62h60M18 80h72"/><path class="a float" d="M84 88l18-18 6 6-18 18-8 2z"/>` },
  { v: "1.0", tag: "Version 1.0", t: "Einsprechen vom Widget", p: "Das Mikrofon im Widget öffnet sofort die Spracheingabe. Haken setzen und Quittieren gehen dort auch, ohne die App zu öffnen.", a: `<rect class="m" x="22" y="18" width="76" height="84" rx="14"/><path d="M60 36a8 8 0 0 1 8 8v12a8 8 0 0 1-16 0V44a8 8 0 0 1 8-8zM44 56a16 16 0 0 0 32 0M60 72v10"/><circle class="fa pulse" cx="86" cy="30" r="4"/>` },
  { v: "1.0", tag: "Version 1.0", t: "Es meldet sich", p: "Fällige Aufgaben kommen als Benachrichtigung mit Ton. Dort kannst du sie gleich erledigen oder um 10 Minuten schieben.", a: `<path d="M36 82V56a24 24 0 0 1 48 0v26l6 8H30zM52 98h16"/><circle class="fa pulse" cx="84" cy="36" r="5"/>` },
  { v: "1.0", tag: "Version 1.0", t: "Gleiche Liste am PC", p: "Ein Code verbindet Handy und Laptop. Alles wird verschlüsselt abgeglichen, auch wenn du zwischendurch offline bist.", a: `<rect x="12" y="34" width="62" height="42" rx="4"/><path d="M32 88h22"/><rect x="82" y="46" width="26" height="46" rx="5"/><path class="a float" d="M66 22h20M80 16l6 6-6 6"/>` },
  { v: "1.1", tag: "Version 1.1", t: "Scannen statt tippen", p: "MerkWerk am PC zeigt jetzt einen QR-Code. Oben rechts auf das Gerätesymbol tippen, scannen, verbunden.", a: `<path d="M24 44V32a8 8 0 0 1 8-8h12M76 24h12a8 8 0 0 1 8 8v12M96 76v12a8 8 0 0 1-8 8H76M44 96H32a8 8 0 0 1-8-8V76"/><path class="m" d="M42 42h12v12H42zM66 42h12v12H66zM42 66h12v12H42zM66 66h4M78 66v4M70 78h8"/><path class="a pulse" d="M30 60h60"/>` },
  { v: "1.2", tag: "Version 1.2", t: "Abgleich repariert", p: "Handy und PC hatten jeder einen eigenen Code. Tippe oben rechts auf das Gerätesymbol und scanne den QR-Code am PC, dann zeigen beide dieselbe Liste.", a: `<rect x="12" y="34" width="62" height="42" rx="4"/><path d="M32 88h22"/><rect x="82" y="46" width="26" height="46" rx="5"/><path class="a pulse" d="M34 55l7 7 13-15"/>` },
  { v: "1.3", tag: "Version 1.3", t: "Eigene Kategorien", p: "Neben KI, Apps und Sonst legst du jetzt eigene an, mit Farbe und Stichwörtern. Tippe in der Liste auf das Plus neben den Kategorien.", a: `<circle cx="34" cy="60" r="14"/><circle class="m" cx="66" cy="60" r="14"/><path class="a" d="M98 50v20M88 60h20"/>` },
  { v: "1.3", tag: "Version 1.3", t: "Es lernt mit", p: "Ordne eine Aufgabe einmal selbst zu. Ähnliche sortiert MerkWerk danach allein ein. Das passiert auf deinen Geräten, ohne KI-Dienst.", a: `<path class="m" d="M18 40h40M18 60h30M18 80h36"/><path class="float" d="M66 60h22M80 50l10 10-10 10"/><circle class="fa pulse" cx="102" cy="60" r="6"/>` },
  { v: "1.8", tag: "Version 1.8", t: "Jetzt über Google Play", p: "MerkWerk wird ab jetzt automatisch über Google Play aktualisiert. Deine Aufgaben, Kategorien und der Abgleich bleiben erhalten.", a: `<circle class="m" cx="60" cy="60" r="38"/><path class="a pulse" d="M50 42l28 18-28 18z"/>` },
  { v: "1.7", tag: "Version 1.7", t: "Erledigt bleibt erledigt", p: "Abgehakte Aufgaben kommen nicht mehr zurück, auch nicht mit Wiederholung. Soll nur dieser eine Termin erledigt sein, tippe danach auf „Nur diesmal“.", a: `<circle cx="60" cy="60" r="36"/><path class="a pulse" d="M44 61l11 11 22-24"/>` },
  { v: "1.6", tag: "Version 1.6", t: "Alles in einem Fenster", p: "Das Plus öffnet jetzt ein Fenster. Kalender, Uhrzeit, Timer, Wiederholung und Kategorie stellst du gleich beim Anlegen ein.", a: `<rect x="22" y="28" width="76" height="68" rx="8"/><path class="m" d="M22 46h76M42 20v14M78 20v14"/><path class="a pulse" d="M60 58v26M47 71h26"/>` },
  { v: "1.6", tag: "Version 1.6", t: "Vorher und nachhaken", p: "MerkWerk meldet sich auf Wunsch schon 5 Minuten bis 1 Woche vorher. Und es hakt nach, bis du die Aufgabe abhakst.", a: `<circle cx="60" cy="62" r="34"/><path d="M60 42v20l13 9"/><path class="m" d="M30 24l-12 11M90 24l12 11"/><circle class="fa pulse" cx="94" cy="92" r="5"/>` },
  { v: "1.5", tag: "Version 1.5", t: "Alle Kategorien ändern", p: "Auch KI, Apps und Sonst lassen sich umbenennen, umfärben und mit Stichwörtern füllen. Kategorie wählen, dann „bearbeiten“, oder in den Einstellungen.", a: `<circle cx="34" cy="60" r="14"/><circle class="m" cx="66" cy="60" r="14"/><path class="a float" d="M84 84l20-20 7 7-20 20-9 2z"/>` },
  { v: "1.4", tag: "Version 1.4", t: "Stichwörter von allein", p: "Beim Anlegen einer Kategorie füllt „Automatisch füllen“ die Stichwörter: aus deinen Aufgaben und einer eingebauten Liste.", a: `<path class="m" d="M20 40h52M20 58h40M20 76h46"/><path class="a pulse" d="M92 44v32M76 60h32"/>` },
  { v: "1.4", tag: "Version 1.4", t: "Zurück zu allen", p: "Vor den Kategorien steht jetzt „Alle“. Ein Tipp darauf oder die Zurück-Taste zeigt wieder die ganze Liste.", a: `<rect x="14" y="48" width="36" height="24" rx="12"/><circle class="fa pulse" cx="32" cy="60" r="4"/><rect class="m" x="58" y="48" width="22" height="24" rx="11"/><rect class="m" x="88" y="48" width="22" height="24" rx="11"/>` },
];
let slides = [];
function news(l) {
  slides = l; $("#newsK").textContent = "MerkWerk " + VER;
  $("#newsT").innerHTML = l.map(s => `<div class="slide vis"><div class="art"><svg viewBox="0 0 120 120">${s.a}</svg></div><div class="tag">${s.tag}</div><h3>${s.t}</h3><p>${s.p}</p></div>`).join("");
  $("#news").hidden = false; $("#newsT").scrollLeft = 0; dots();
}
const at0 = () => Math.round($("#newsT").scrollLeft / Math.max(1, $("#newsT").clientWidth));
const dots = () => { const n = at0(); $("#newsD").innerHTML = slides.map((_, k) => `<i class="${k === n ? "on" : ""}"></i>`).join(""); $("#newsN").textContent = n < slides.length - 1 ? "Weiter" : "Los geht’s"; };
$("#newsT").addEventListener("scroll", dots);

// Eingabezeile: eine einzige, sie wandert dorthin, wo sie gebraucht wird
const Q = document.createElement("div");
Q.innerHTML = `<div class="quick"><input id="q" aria-label="Neue Aufgabe" placeholder="Was willst du dir merken?" autocomplete="off" enterkeyhint="done" maxlength="500"><button class="ring-btn" data-a="mic" aria-label="Einsprechen">${ic("mic")}</button><button class="ring-btn fill" data-a="${QUICK ? "add" : "form"}" aria-label="${QUICK ? "Merken" : "Neue Erinnerung"}">${ic("plus")}</button></div><div id="hint" aria-live="polite"></div><div class="chips" id="qt"></div>`;
$(QUICK ? "#qslot" : "#qhome").append(Q);
const q = $("#q");
function hint() {
  const v = q.value.trim(), p = v && make(v);
  $("#hint").textContent = v ? "Wird: " + [p.text, nameOf(p.topic), p.day !== null ? when(p) : "ohne Termin", p.rep ? REPS.find(r => r[0] === p.rep)[1].toLowerCase() : "", p.flag ? "wichtig" : ""].filter(Boolean).join(" · ") : "";
  $("#qt").innerHTML = v || QUICK ? [["", "Auto"], ...TOPICS].map(([k, n]) => chip("qtopic", k, esc(n), (U.topic ?? "") === k)).join("") + (QUICK ? `<button class="chip" data-a="form">Mehr einstellen</button>` : "") : "";
  $("#qt").style.marginTop = v || QUICK ? "12px" : 0;
}

function draw() {
  if (QUICK) return hint();
  document.querySelectorAll(".view").forEach(e => e.classList.toggle("active", e.id === "v-" + U.view));
  document.querySelectorAll("nav [data-v]").forEach(b => { b.classList.toggle("on", b.dataset.v === U.view); b.setAttribute("aria-current", b.dataset.v === U.view ? "page" : "false"); });
  const l = LK(), focus = document.activeElement === q;
  $("#syncBtn").innerHTML = ic("dev"); $("#syncBtn").classList.toggle("off", !l.code); $("#syncBtn").setAttribute("aria-label", l.code ? l.error ? "Abgleich, Problem" : "Abgleich, verbunden" : "Abgleich einrichten");
  if (U.view === "cal") $("#qhome").append(Q); // vor dem Neuzeichnen retten
  ({ list, cal, timer, set: settings })[U.view]();
  const home = U.view === "cal" ? $("#qcal") : $("#qhome"); if (Q.parentNode !== home) home.append(Q);
  if (focus) q.focus();
  undoBar(); hint();
}
const edit = fn => { if (U.sheet === "neu") U.draft = fn(U.draft); else change(U.edit, i => fn(i)); }, own = k => { if (U.sheet === "neu") U.draft.own[k] = true; }, moved = (i, day, time) => ({ ...i, timer: undefined, day, time, dom: undefined, snooze: undefined, rep: day === null ? null : i.rep }), flip = (l, v) => (l.includes(v) ? l.filter(x => x !== v) : [...l, v]);
const ONLY = new Set(["catfill", "catask", "catnew", "catedit", "cathue", "catsave", "catdel", "none", "mic", "poke", "newsnext", "fsend", "notif", "try", "pin", "export", "import", "store", "link", "intro", "fb", "priv", "sync", "syncnow", "scan", "appset", "linkuse", "unlink", "unlinkgo", "edit", "qclose", "form", "fwhen", "fmonth", "fsave", "ftype", "farea", "frate", "fquick", "close"]); // ändern keine Aufgaben
const ACT = {
  none() { }, view(v) { if (U.view === v) $("#v-" + v).scrollTop = 0; U.view = v; U.tip = null; if (v !== "cal") U.sel = null; }, filter(v) { U.filter = !v || U.filter === v ? null : v; }, qtopic(v) { U.topic = v || null; },
  poke() { U.tip = TIPS[(U.n = ((U.n ?? -1) + 1) % TIPS.length)]; U.poke = true; list(); setTimeout(() => { U.poke = false; $("#merki").classList.remove("poke"); }, 450); },
  mic() { N.voice(); }, form() { startDraft(q.value.trim()); }, add() { const v = q.value.trim(); if (!v) return q.focus(); const it = make(v); if (U.topic) learn(it.text, U.topic); if (U.filter && U.filter !== it.topic) U.filter = null; S.items = [it, ...live()]; q.value = ""; U.topic = null; if (QUICK) { save(); N.close(); } else { toast("Gemerkt"); if (!S.askedNotif && !N.notifOk()) { S.askedNotif = true; N.askNotif(); } } }, qclose() { N.close(); },
  toggle(v, id) { const i = live().find(x => x.id === id); if (!i) return; if (i.rep && !i.done) { keep("Ganz abgeschlossen"); U.undo.next = id; } change(id, i.done ? reopen : finish); }, next(v, id) { id = id || U.edit; const i = live().find(x => x.id === id); if (!i) return; U.undo = null; change(id, nextTime); U.sheet = null; sheet(); toast("Nächster Termin: " + when(live().find(x => x.id === id))); }, edit(v, id) { U.edit = id; U.when = null; U.month = null; open("edit"); }, close() { document.activeElement?.blur(); const was = U.sheet; if (was === "cat" && U.draft) { open("neu"); return; } if (was === "neu") { q.value = U.draft.raw.trim(); U.draft = null; hint(); } U.sheet = null; U.edit = null; U.ask = false; U.syncErr = ""; if (U.stale) { save(); read(); U.stale = false; } sheet(); if (was === "edit" || was === "sync") draw(); },
  ack(v, id) { keep("Quittiert"); S.items = live().filter(i => i.id !== id); }, ackall() { keep("Erledigte quittiert"); const hit = i => i.done && (!U.filter || i.topic === U.filter); S.items = live().filter(i => !hit(i)); },
  del() { keep("Gelöscht"); S.items = live().filter(i => i.id !== U.edit); U.edit = null; }, undo() { S.items = U.undo.items; U.undo = null; }, link() { N.openUrl(live().find(i => i.id === U.edit).url); },
  fwhen(v) { U.when = U.when === v ? null : v; U.month = null; keepScroll(); }, fmonth(v) { const p = partsOf(U.month ?? cur().day ?? today()); U.month = dayAt(p.year, p.month + +v, 1); keepScroll(); },
  fday(v) { own("when"); edit(i => moved(i, +v, i.time === null || i.timer ? null : at(+v, minOf(i.time)))); U.month = null; }, fnotime() { own("when"); edit(i => moved(i, i.day, null)); },
  ftimer(v) { setTimer(+v); },
  fsave() {
    const { raw, own: o, timer, ...d } = U.draft; if (!raw.trim()) { toast("Schreib kurz auf, woran du denken willst."); return $("#sheet textarea").focus(); }
    if (timer) { d.time = Date.now() + timer * 60000; d.day = dayOf(d.time, ZONE); d.rep = null; d.lead = 0; }
    if (!d.lead || d.day === null) delete d.lead; if (!d.nag || d.day === null) delete d.nag;
    if (o.topic) learn(d.text, d.topic);
    S.items = [d, ...live()]; U.draft = null; U.sheet = null; U.topic = null; q.value = ""; if (U.filter && U.filter !== d.topic) U.filter = null;
    document.activeElement?.blur(); save(); if (U.stale) { read(); U.stale = false; }
    if (QUICK) return N.close();
    sheet(); draw(); toast(d.day === null ? "Gemerkt" : "Gemerkt für " + when(d)); if (d.day !== null && !S.askedNotif && !N.notifOk()) { S.askedNotif = true; save(); N.askNotif(); }
  },
  topic(v) { own("topic"); edit(i => { if (U.sheet !== "neu" && i.topic !== v) learn(i.text, v); return { ...i, topic: v }; }); }, plan(v) { own("when"); U.when = null; edit(i => (v === "" ? moved(i, null, null) : moved(i, today() + +v, i.time === null || i.timer ? null : at(today() + +v, minOf(i.time))))); },
  day(v) { U.sel = +v; }, now() { U.sel = null; }, month(v) { const p = partsOf(U.sel ?? today()), d = partsOf(dayAt(p.year, p.month + +v, 1)), t = partsOf(today()); U.sel = d.year === t.year && d.month === t.month ? today() : dayAt(d.year, d.month, 1); },
  tset(v) { S.timer = { min: +v, end: null }; }, tby(v) { S.timer = { min: Math.min(600, Math.max(1, S.timer.min + +v)), end: null }; }, tstart() { S.timer.end = Date.now() + S.timer.min * 60000; if (!N.notifOk()) N.askNotif(); }, tstop() { S.timer.end = null; }, tmore() { S.timer.min += 5; S.timer.end += 300000; },
  notif() { N.askNotif(); }, try() { if (N.notifOk()) N.tryNotif(); else N.askNotif(); }, pin() { if (N.pinWidget() === false) toast("Halte den Startbildschirm gedrückt und wähle Widgets, MerkWerk."); },
  export() { N.exportFile(asJson(), "merkwerk-sicherung-" + iso(today()) + ".json"); }, import() { N.importFile(); }, store() { N.openUrl("https://play.google.com/store/apps/details?id=de.hitzler.merkwerk"); },
  intro() { news(NEWS); }, newsnext() { const n = at0(); if (n < slides.length - 1) $("#newsT").scrollTo({ left: (n + 1) * $("#newsT").clientWidth, behavior: "smooth" }); else { ACT.newsend(); done(); } }, newsend() { $("#news").hidden = true; const first = !S.seen; S.seen = VER; if (first && !N.notifOk()) N.askNotif(); },
  fb() { open("fb"); }, priv() { open("priv"); }, sync() { open("sync"); }, ftype(v) { U.fb.type = v; keepScroll(); }, farea(v) { U.fb.area = flip(U.fb.area, v); keepScroll(); }, fquick(v) { U.fb.quick = flip(U.fb.quick, v); keepScroll(); }, frate(v) { U.fb.rate = +v; keepScroll(); },
  fsend() { const f = U.fb; N.share(["MerkWerk-Feedback: " + f.type, f.area.length ? "Bereich: " + f.area.join(", ") : "", f.rate ? "Bewertung: " + f.rate + " von 5" : "", ...f.quick.map(x => "- " + x), f.text, f.dev ? "MerkWerk " + VER + ", " + N.device() : ""].filter(Boolean).join("\n")); },
  syncnow() { N.syncNow(); toast("Gleiche ab …"); }, unlink() { U.ask = true; sheet(); }, unlinkgo(v) { U.ask = false; N.disconnect(!!v); },
  catnew(v) { U.cat = catForm(null); if (v === "task") U.cat.task = U.edit; open("cat"); }, catedit(v) { U.cat = catForm(v); open("cat"); }, cathue(v) { U.cat.color = v; keepScroll(); },
  catfill() { catFill(); keepScroll(); }, catask() { N.openUrl(askClaude(U.cat.name.trim())); },
  catsave() { U.cat.err = saveCat(); if (U.cat.err) return keepScroll(); const n = U.moved, back = U.cat.task; save(); if (U.draft) { U.draft.topic = TOPICS.find(t => flat(t[1]) === flat(U.cat.name))?.[0] ?? "sonst"; U.draft.own.topic = true; open("neu"); } else if (back) open("edit"); else { U.sheet = null; sheet(); } draw(); toast(n ? "Gespeichert, " + n + (n === 1 ? " Aufgabe" : " Aufgaben") + " einsortiert" : "Kategorie gespeichert"); },
  catdel() { if (!U.cat.sure) { U.cat.sure = true; return keepScroll(); } dropCat(U.cat.key); U.undo = null; U.sheet = null; sheet(); done(); toast("Kategorie gelöscht"); },
  scan() { U.syncErr = ""; N.scan(); }, appset() { N.appSettings(); },
  linkuse() { const c = $("#code").value.toUpperCase().replace(/[^A-Z0-9]/g, ""); U.code = $("#code").value; if (!/^[A-HJKMNP-Z2-9]{20}$/.test(c)) { U.syncErr = "Der Code hat 20 Zeichen, ohne 0, O, 1, I und L."; return sheet(); } U.busy = true; U.syncErr = ""; sheet(); N.connect(c); },
};
const setTimer = n => { own("when"); const now = Date.now(); edit(i => (U.sheet === "neu" ? { ...moved(i, null, null), timer: n || undefined, lead: undefined } : n ? { ...moved(i, dayOf(now + n * 60000, ZONE), now + n * 60000), rep: null, lead: undefined } : i)); };
const keepScroll = () => { const y = $("#sheet .sheet-in").scrollTop; sheet(); $("#sheet .sheet-in").scrollTop = y; };
document.addEventListener("click", e => { const b = e.target.closest("[data-a]"); if (!b) return; const a = b.dataset.a; ACT[a](b.dataset.v, +b.dataset.id); if (ONLY.has(a)) return; if (QUICK) { if (a === "qtopic") hint(); return; } done(); if (U.sheet) keepScroll(); });
document.addEventListener("change", e => {
  const k = e.target.dataset.c, v = e.target.value, on = e.target.checked; if (!k || k === "text" || k === "fbtext" || k.startsWith("cat")) return;
  if (k === "fbdev") { U.fb.dev = on; return; }
  if (["time", "rep", "lead"].includes(k)) own("when"); if (k === "flag") own("flag");
  if (k === "allday") S.opt.allday = v; else if (k in S.opt) S.opt[k] = on;
  else if (k === "ftimer") setTimer(Math.min(1440, Math.max(0, Math.round(+v || 0))));
  else if (k === "lead" || k === "nag") edit(i => ({ ...i, [k]: +v || undefined, snooze: undefined, day: i.day ?? (i.timer ? null : today()) }));
  else if (k === "flag") edit(i => ({ ...i, flag: on }));
  else if (k === "day") edit(i => { const d = v ? fromIso(v) : null; return moved(i, d, d === null || i.time === null ? null : at(d, minOf(i.time))); });
  else if (k === "time") edit(i => { const d = i.day ?? (v ? today() : null); return moved(i, d, v ? at(d, hm(v)) : null); });
  else if (k === "rep") edit(i => ({ ...i, rep: v || null, day: v ? i.day ?? today() : i.day }));
  done(); if (U.sheet) keepScroll();
});
document.addEventListener("input", e => { if (e.target === q) return hint(); if (e.target.id === "code") U.code = e.target.value; const k = e.target.dataset.c, v = e.target.value; if (k === "fbtext") U.fb.text = v; if (k === "catname") U.cat.name = v; if (k === "catwords") U.cat.words = v; if (k === "text" && U.sheet === "neu") { readDraft(v); bodyOnly(); } else if (k === "text" && v.trim()) { edit(i => ({ ...i, text: v.trim().slice(0, 500) })); clearTimeout(save.t); save.t = setTimeout(done, 400); } });
document.addEventListener("keydown", e => { if (e.key === "Enter" && e.target === q && !e.isComposing) { ACT.add(); if (!QUICK) done(); } });

// Rufe aus dem Android-Teil
window.setInsets = (t, b, kb) => { const r = document.documentElement; r.style.setProperty("--sat", t + "px"); r.style.setProperty("--sab", b + "px"); r.classList.toggle("kb", kb); };
window.onBack = () => { if (!$("#news").hidden) { ACT.newsend(); done(); return true; } if (U.sheet) { ACT.close(); return true; } if (QUICK) return false; if (U.view === "list" && U.filter) { U.filter = null; draw(); return true; } if (U.view !== "list") { ACT.view("list"); draw(); return true; } return false; };
window.onRemote = () => { if (QUICK) return read(); clearTimeout(save.t); if (/^(text|cat)/.test(document.activeElement?.dataset?.c ?? "")) { U.stale = true; return; } U.stale = false; read(); draw(); if (U.sheet === "edit" || U.sheet === "neu") keepScroll(); };
window.onSync = () => { if (U.view === "set") settings(); if (U.sheet === "sync" && !U.busy && document.activeElement?.id !== "code") keepScroll(); };
window.onLinked = err => { U.busy = false; U.syncErr = err || ""; if (!err) { U.code = ""; read(); if (LK().code) { U.sheet = null; sheet(); toast("Verbunden mit dem PC"); } } if (U.sheet === "sync") sheet(); else if (err) toast(err); draw(); };
window.onScanned = c => { U.denied = false; U.busy = true; U.syncErr = ""; open("sync"); N.connect(c); };
window.onScanError = no => { U.denied = no; U.syncErr = no ? "Ohne Kamera geht das Scannen nicht. Erlaube sie in den Einstellungen oder gib den Code ein." : "Die Kamera ließ sich nicht öffnen. Du kannst den Code auch eingeben."; open("sync"); };
window.onSpoken = t => { q.value = t; hint(); q.focus(); };
window.openItem = id => { if (live().some(i => i.id === id)) { if (U.draft) { q.value = U.draft.raw.trim(); U.draft = null; } U.when = null; U.month = null; $("#splash")?.remove(); U.edit = id; open("edit"); } };
window.onImport = t => { try { const d = JSON.parse(t); if (!Array.isArray(d.items)) throw 0; const have = new Set(joined().map(i => i.id)); let n = 0; const extra = d.items.filter(i => (i.kind === "cat" || (i.kind === "learn" && !S.learn)) && i.id > 1e12 && !have.has(i.id) && typeof i.text === "string"); split([...joined(), ...extra]); for (const i of d.items) if (!i.kind && typeof i.text === "string" && i.text.trim() && !have.has(i.id)) { S.items.push({ day: null, time: null, rep: null, done: false, ...i, id: i.id > 1e12 ? i.id : fresh() + n * 1000, text: i.text.slice(0, 500), topic: TOPICS.some(t => t[0] === i.topic) ? i.topic : "sonst" }); n++; } done(); toast(n + (n === 1 ? " Aufgabe geladen" : " Aufgaben geladen")); } catch (e) { toast("Das ist keine MerkWerk-Sicherung."); } };
window.toast = toast;

read();
document.querySelectorAll(".vlabel").forEach(e => { e.textContent = VER; });
draw();
if (QUICK) setTimeout(() => q.focus(), 150);
else {
  const end = () => { $("#splash")?.classList.add("out"); setTimeout(() => $("#splash")?.remove(), 300); };
  const num = v => v.split(".").reduce((a, b) => a * 1000 + +b, 0), l = !S.seen ? NEWS : NEWS.filter(s => s.v && num(s.v) > num(S.seen));
  if (l.length) news(l);
  $("#splash").addEventListener("click", end); setTimeout(end, 1250);
  let day = today();
  setInterval(() => { if (document.hidden) return; if (U.view === "timer" && S.timer.end) timer(); }, 500);
  setInterval(() => { if (document.hidden) return; if (LK().code) N.syncNow(); if (day !== today() || (!U.sheet && U.view !== "set" && document.activeElement !== q)) { day = today(); draw(); } }, 5000);
}
