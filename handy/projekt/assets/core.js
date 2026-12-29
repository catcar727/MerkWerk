// Dates
const DAY = 86400000;
const dayAt = (year, month, day) => Date.UTC(year, month - 1, day) / DAY;
const FORMATS = new Map(), formatOf = (locale, options) => { const key = locale + JSON.stringify(options); if (!FORMATS.has(key)) FORMATS.set(key, new Intl.DateTimeFormat(locale, options)); return FORMATS.get(key); };
const dayOf = (when, zone) => {
  if (typeof when === "number" && Math.abs(when) < 1e7) return when;
  const p = {};
  for (const { type, value } of formatOf("en-US", { timeZone: zone, year: "numeric", month: "numeric", day: "numeric" }).formatToParts(new Date(when))) p[type] = +value;
  return dayAt(p.year, p.month, p.day);
};
const partsOf = day => { const d = new Date(day * DAY); return { year: d.getUTCFullYear(), month: d.getUTCMonth() + 1, n: d.getUTCDate(), weekday: d.getUTCDay() }; };
const sayDay = (day, options) => formatOf("de-DE", { ...options, timeZone: "UTC" }).format(new Date(day * DAY));
const at = (day, min) => { const p = partsOf(day); return new Date(p.year, p.month - 1, p.n, 0, min).getTime(); };   // minutes of that day
const minOf = time => { const x = new Date(time); return x.getHours() * 60 + x.getMinutes(); };
const weekOf = day => Array.from({ length: 7 }, (_, i) => day - (partsOf(day).weekday + 6) % 7 + i);
const daysInMonth = (year, month) => partsOf(dayAt(year, month + 1, 0)).n;
// Reads "morgen 18 Uhr", "Freitag", "in 2 Stunden", "am 24.12." out of the text.
const WEEKDAYS = ["sonntag", "montag", "dienstag", "mittwoch", "donnerstag", "freitag", "samstag"];
const word = s => new RegExp("(?<![\\p{L}\\d.:])(?:" + s + ")(?![\\p{L}\\d])", "iu");
const IN = word("in (\\d{1,3}|einer|einem) (minuten?|min|stunden?|std|h|tag(?:en)?|wochen?)");
const DATE = /(?<![\p{L}\d])am (\d{1,2})\.(\d{1,2})\.(?!\d)/iu;
const NAMED = word("(?:am )?(heute|morgen|übermorgen|" + WEEKDAYS.join("|") + ")(?: (früh|mittag|nachmittag|abend))?");
const TIME = word("(?:um )?(\\d{1,2})(?:[:.](\\d{2}))? ?uhr|(?:um )?(\\d{1,2}):(\\d{2})");
const REP = word("(täglich|jeden tag)|(wöchentlich|jede woche)|(monatlich|jeden monat)|jeden (" + WEEKDAYS.join("|") + ")");
const HOURS = { "früh": 8, mittag: 12, nachmittag: 15, abend: 19 };
// Dictated words: "halb acht", "zwanzig Uhr", "in einer halben Stunde", "am 24. Dezember"
const NUMS = "null|ein|zwei|drei|vier|fünf|sechs|sieben|acht|neun|zehn|elf|zwölf|dreizehn|vierzehn|fünfzehn|sechzehn|siebzehn|achtzehn|neunzehn|zwanzig|einundzwanzig|zweiundzwanzig|dreiundzwanzig".split("|");
const MONTHS = "januar|februar|märz|april|mai|juni|juli|august|september|oktober|november|dezember".split("|");
const NUMW = "(\\d{1,2}|eins|dreißig|" + NUMS.join("|") + ")";
const num = w => (/^\d/.test(w) ? +w : /^eins$/i.test(w) ? 1 : /^dreißig$/i.test(w) ? 30 : NUMS.indexOf(w.toLowerCase()));
const every = s => new RegExp(word(s).source, "giu");
const spoken = text => {
  const ask = /^\s*erinner[en]? mich( bitte)?( daran)?[\s,:]*/i, t = text.replace(ask, "")
    .replace(every("in einer halben stunde"), "in 30 Minuten").replace(every("in einer viertelstunde"), "in 15 Minuten")
    .replace(every("(?:um )?halb " + NUMW), (_, n) => (num(n) + 23) % 24 + ":30").replace(every("(?:um )?viertel nach " + NUMW), (_, n) => num(n) + ":15").replace(every("(?:um )?viertel vor " + NUMW), (_, n) => (num(n) + 23) % 24 + ":45")
    .replace(every(NUMW + " uhr(?: (15|20|30|40|45|50|dreißig))?"), (_, h, m) => num(h) + (m ? ":" + String(num(m)).padStart(2, "0") : "") + " Uhr").replace(every("um " + NUMW + "(?= *$|,)"), (_, n) => num(n) + " Uhr")
    .replace(every("in " + NUMW + "(?= (?:minute|stunde|tag|woche))".replace("))", ")\\p{L}*)")), (_, n) => "in " + num(n))
    .replace(every("am (\\d{1,2})\\.? (" + MONTHS.join("|") + ")"), (_, d, m) => "am " + d + "." + (MONTHS.indexOf(m.toLowerCase()) + 1) + ".");
  return { said: t, asked: ask.test(text) };
};
const parse = (text, now, zone) => {
  const { said, asked } = spoken(text);
  let rest = said, late = false, day = null, time = null, rep = null, flag = false, m;
  const cut = () => { rest = rest.replace(m[0], " "); };
  const today = dayOf(now, zone);
  if ((m = rest.match(word("wichtig[:!]?")))) { flag = true; cut(); }
  if ((m = rest.match(REP))) {
    rep = m[1] ? "day" : m[3] ? "month" : "week";
    day = m[4] ? today + (WEEKDAYS.indexOf(m[4].toLowerCase()) - partsOf(today).weekday + 7) % 7 : null;
    cut();
  }
  if ((m = rest.match(IN))) {
    const n = +m[1] || 1, unit = m[2].toLowerCase();
    if (unit[0] === "t") day = today + n;
    else if (unit[0] === "w") day = today + 7 * n;
    else { time = now + n * (unit[0] === "m" ? 60000 : 3600000); day = dayOf(time, zone); }
    cut();
  } else if ((m = rest.match(DATE)) && +m[2] >= 1 && +m[2] <= 12 && +m[1] >= 1 && +m[1] <= 31) {
    const y = partsOf(today).year;
    day = dayAt(y, +m[2], +m[1]);
    if (day < today) day = dayAt(y + 1, +m[2], +m[1]);
    cut();
  } else if ((m = rest.match(NAMED))) {
    const w = m[1].toLowerCase(), i = WEEKDAYS.indexOf(w);
    day = i >= 0 ? today + ((i - partsOf(today).weekday + 7) % 7 || 7) : today + ["heute", "morgen", "übermorgen"].indexOf(w);
    late = /abend|nachmittag/i.test(m[2] ?? "");
    if (m[2]) time = at(day, HOURS[m[2].toLowerCase()] * 60);
    cut();
  }
  if ((m = rest.match(word("abends|nachmittags")))) { late = true; cut(); }
  if ((m = rest.match(TIME))) {
    const said12 = +(m[1] ?? m[3]), h = late && said12 > 0 && said12 < 12 ? said12 + 12 : said12, min = +(m[2] ?? m[4] ?? 0);
    if (h < 24 && min < 60) {
      if (day === null) day = at(today, h * 60 + min) > now ? today : today + 1;
      time = at(day, h * 60 + min);
      cut();
    }
  }
  if (rep && day === null) day = today;
  const clean = rest.replace(/\s+/g, " ").replace(/^[\s,:;-]+|[\s,:;-]+$/g, "").replace(asked ? /^(an|daran,?) /i : /^$/, "");
  return { text: clean ? (/^\S+\.\S/.test(clean) ? clean[0] : clean[0].toUpperCase()) + clean.slice(1) : text.trim(), day, time, rep, flag };
};
const basic = text => (word("ki|ai|claude|chatgpt|gpt[-\\d.]*|gemini|copilot|llm|prompts?|skills?|agent(?:en)?").test(text) ? "ki" : /\bapps?\b|\bapk\b|werk\b|play store|android|github/i.test(text) ? "apps" : "sonst");
// Nächster Termin einer Wiederholung, nur auf Wunsch („Nur diesmal“)
const advance = it => {
  let day = it.day ?? it.doneDay, dom = it.dom ?? partsOf(day).n, was = it.doneDay ?? day;
  do {
    if (it.rep === "day") day = Math.max(day, was) + 1;
    else if (it.rep === "week") day += 7;
    else { const p = partsOf(dayAt(partsOf(day).year, partsOf(day).month + 1, 1)); day = dayAt(p.year, p.month, Math.min(dom, daysInMonth(p.year, p.month))); }
  } while (day <= was);
  return { ...it, day, dom, time: it.time === null ? null : at(day, minOf(it.time)), done: false };
};
// Kategorien: drei feste und eigene. Eigene liegen als Eintrag mit kind "cat" zwischen den Aufgaben, so gleicht der Abgleich sie mit ab.
const BASIC = [["ki", "KI"], ["apps", "Apps"], ["sonst", "Sonst"]], HUES = ["#b9e3a0", "#ffb59e", "#d5bbff", "#8fe0d0", "#f9b0d6", "#ffc46b", "#d9d2c3", "#a9c1ff"], CAT_MAX = 12, WORDS_MAX = 600, LEARN_ID = 1000000000000001, BASIC_ID = { ki: 1000000000000002, apps: 1000000000000003, sonst: 1000000000000004 };
// Auch KI, Apps und Sonst lassen sich ändern: dann liegt ein Eintrag mit base dafür vor. off heißt gelöscht.
const keyOf = c => c.base ?? "c" + c.id;
let TOPICS = BASIC;
const nameOf = id => (TOPICS.find(t => t[0] === id) ?? TOPICS.at(-1))[1];
const catOf = id => S.cats.find(c => keyOf(c) === id);
const hue = id => { const c = catOf(id), own = c && /^#[0-9a-f]{6}$/i.test(c.color); return own || (c && !c.base) ? `--c:${own ? c.color : HUES[0]};--o:#191919` : BASIC.some(t => t[0] === id) ? "" : "--c:var(--sonst);--o:#191919"; };
// Trennt, was aus der Datei kommt, in Aufgaben, Kategorien und Gelerntes
const split = list => {
  S.cats = list.filter(i => i.kind === "cat" && (!i.base || BASIC_ID[i.base])).sort((a, b) => a.id - b.id); S.learn = list.find(i => i.kind === "learn") ?? null;
  const basics = BASIC.map(([id, n]) => { const c = catOf(id); return c?.off ? null : [id, String(c?.text ?? n)]; });
  S.items = list.filter(i => !i.kind).map(i => ({ ...i, topic: /^(ki|apps|sonst|c\d+)$/.test(i.topic) && !catOf(i.topic)?.off ? i.topic : "sonst" }));
  TOPICS = [basics[0], basics[1], ...S.cats.filter(c => !c.base).map(c => ["c" + c.id, String(c.text)]), basics[2] ?? BASIC[2]].filter(Boolean);
};
const joined = () => [...live(), ...S.cats, ...(S.learn ? [S.learn] : [])];
const asJson = () => { const { cats, learn, ...r } = S; return JSON.stringify({ ...r, items: joined() }); };
// Welche Kategorie passt? Es zählen Name und Stichwörter der Kategorie, was früher von Hand zugeordnet wurde, und die festen Regeln für KI und Apps.
const STOP = new Set("und oder der die das den dem des ein eine einen einem einer für mit von vom zum zur bei auf aus nach vor über unter bis noch nicht mal mich mir dir ich wir uns ist sind wird soll muss kann machen heute morgen übermorgen früh mittag abend nachmittag uhr wichtig jeden jede jedes tag woche monat täglich wöchentlich monatlich neue neuen neues erinnere erinnern daran bitte montag dienstag mittwoch donnerstag freitag samstag sonntag januar februar märz april mai juni juli august september oktober november dezember minuten stunden http https www com".split(" "));
const tokens = text => [...new Set((String(text).toLowerCase().match(/\p{L}{3,}/gu) ?? []).filter(w => !STOP.has(w)))];
const alike = (a, b) => (a === b ? 2 : a.length > 4 && b.length > 4 && (a.startsWith(b) || b.startsWith(a) || a.endsWith(b) || b.endsWith(a)) ? 1 : 0);
const flat = s => String(s).toLowerCase().replace(/[^\p{L}\d]/gu, "");
// "#Garten" oder "Kategorie Garten" im Text gilt immer und fällt aus dem Text heraus
const named = text => {
  for (const m of text.matchAll(/(?:^|\s)#([\p{L}\d-]+)/gu)) { const t = TOPICS.find(t => flat(t[1]) === flat(m[1])); if (t) return { id: t[0], text: text.replace(m[0], " ").trim() }; }
  for (const t of TOPICS) { const m = text.match(word("(?:in )?(?:die |der )?kategorie " + t[1].replace(/[.*+?^${}()|[\]\\]/g, "\\$&"))); if (m) return { id: t[0], text: text.replace(m[0], " ").trim() }; }
  return null;
};
const guess = text => {
  const hit = named(text); if (hit) return hit.id;
  const score = {}, add = (id, n) => { score[id] = (score[id] ?? 0) + n; }, T = tokens(text), base = basic(text);
  if (base !== "sonst" && !catOf(base)?.off) add(base, 3);
  for (const c of S.cats.filter(c => !c.off)) {
    const id = keyOf(c), own = String(c.text).toLowerCase();
    if (word(own.replace(/[.*+?^${}()|[\]\\]/g, "\\$&")).test(text)) add(id, 10);
    for (const w of String(c.words ?? "").toLowerCase().split(/[,;\n]+/).map(w => w.trim()).filter(w => w.length > 1)) if (/[^\p{L}]/u.test(w) ? text.toLowerCase().includes(w) : w.length > 4 ? (text.toLowerCase().match(/\p{L}+/gu) ?? []).some(t => t.startsWith(w) || t.endsWith(w)) : word(w.replace(/[.*+?^${}()|[\]\\]/g, "\\$&")).test(text)) add(id, 8);
  }
  for (const [w, id, n] of S.learn?.w ?? []) if (TOPICS.some(t => t[0] === id)) for (const t of T) add(id, alike(t, w) * n);
  const best = Object.entries(score).sort((a, b) => b[1] - a[1])[0];
  return best && best[1] > 1 ? best[0] : "sonst";
};
// Merkt sich eine Zuordnung von Hand. Höchstens so viel, wie in einen Eintrag des Abgleichs passt.
const learn = (text, id) => {
  const m = new Map((S.learn?.w ?? []).map(([w, t, n]) => [w, [t, n]]));
  for (const w of tokens(text)) { const e = m.get(w); m.delete(w); m.set(w, !e ? [id, 1] : e[0] === id ? [id, Math.min(5, e[1] + 1)] : e[1] > 2 ? [e[0], e[1] - 1] : [id, 1]); }
  const w = [...m].map(([k, [t, n]]) => [k.slice(0, 40), t, n]);
  while (new TextEncoder().encode(JSON.stringify(w)).length > 4800) w.shift();
  S.learn = { id: LEARN_ID, kind: "learn", text: "Gelernte Wörter", done: false, day: null, time: null, rep: null, topic: "sonst", ...S.learn, w };
};
// Speichert die Kategorie aus dem Formular (U.cat). Gibt einen Fehlertext zurück oder "".
const saveCat = () => {
  const f = U.cat, name = f.name.replace(/\s+/g, " ").trim().slice(0, 20);
  if (!name) return "Gib der Kategorie einen Namen.";
  if (TOPICS.some(t => flat(t[1]) === flat(name) && t[0] !== f.key) || !flat(name)) return "Diesen Namen gibt es schon.";
  if (!f.key && S.cats.filter(c => !c.base).length >= CAT_MAX) return "Mehr als " + CAT_MAX + " eigene Kategorien gehen nicht.";
  const id = f.id ?? BASIC_ID[f.key] ?? fresh(), old = S.cats.find(c => c.id === id), key = f.key ?? "c" + id, c = { kind: "cat", done: false, day: null, time: null, rep: null, topic: "sonst", ...old, id, text: name, color: f.color, words: f.words.trim().slice(0, WORDS_MAX), ...(BASIC_ID[key] ? { base: key } : {}) };
  split([...live(), ...S.cats.filter(x => x.id !== id), c, ...(S.learn ? [S.learn] : [])]);
  let n = 0; S.items = S.items.map(i => (i.id === f.task ? { ...i, topic: key } : key !== "sonst" && i.topic === "sonst" && !i.done && guess(i.text) === key ? (n++, { ...i, topic: key }) : i));
  U.moved = n; return "";
};
const dropCat = key => {
  const base = BASIC_ID[key], c = catOf(key), rest = S.cats.filter(c => keyOf(c) !== key);
  if (base) rest.push({ kind: "cat", done: false, day: null, time: null, rep: null, topic: "sonst", words: "", color: "", ...c, id: base, base: key, text: nameOf(key), off: true });
  split([...live().map(i => (i.topic === key ? { ...i, topic: "sonst" } : i)), ...rest, ...(S.learn ? [{ ...S.learn, w: S.learn.w.filter(x => x[1] !== key) }] : [])]); if (U.filter === key) U.filter = null; if (U.topic === key) U.topic = null;
};
const catForm = key => { const c = key ? catOf(key) : null, fixed = !!BASIC_ID[key]; return { key: key ?? null, fixed, id: c?.id ?? null, name: key ? nameOf(key) : "", color: c?.color ?? (fixed ? "" : null) ?? HUES.find(h => !S.cats.some(c => c.color === h)) ?? HUES[0], words: c?.words ?? "", task: null, err: "", note: "", ask: false, sure: false }; };
// Wortlisten für „Automatisch füllen“: Namen, unter denen ein Thema bekannt ist, und seine Stichwörter
const THEMES = [
  ["ki ai künstliche intelligenz", "claude, chatgpt, gemini, copilot, prompt, chatbot, modell, artefakt, agent, connector, anthropic, openai, midjourney, sprachmodell, skill, projektwissen, bildgenerator, automatisieren"],
  ["apps app programmieren entwicklung software", "apk, play store, version, build, update, android, release, widget, github, repo, supabase, bug, fehler beheben, icon, launcher, screenshot, beta, datenbank, entwickeln, oberfläche"],
  ["garten balkon pflanzen beet terrasse", "rasen, hecke, unkraut, gießen, blumen, beet, pflanzen, säen, ernten, kompost, dünger, laub, gartenhaus, bewässerung, rasenmäher, baum, strauch, tomaten, gemüse, zaun, terrasse, teich"],
  ["haushalt putzen wohnung sauber", "putzen, staubsaugen, wischen, wäsche, bügeln, spülmaschine, fenster, müll, gelber sack, altpapier, biotonne, aufräumen, betten, badezimmer, entkalken, kühlschrank, backofen, keller, staub"],
  ["auto kfz fahrzeug wagen motorrad werkstatt", "reifen, ölwechsel, tüv, werkstatt, tanken, inspektion, scheibenwischer, bremsen, waschanlage, batterie, kennzeichen, zulassung, ladekabel, wallbox, vignette, motor, felgen, kundendienst, audi"],
  ["einkauf einkaufen supermarkt besorgungen besorgung lebensmittel", "kaufen, einkaufen, besorgen, supermarkt, milch, brot, butter, eier, käse, wurst, obst, gemüse, getränke, mehl, zucker, kaffee, drogerie, bäcker, metzger, aldi, lidl, rewe, edeka, dm"],
  ["kinder kind familie söhne sohn tochter baby", "kinder, kita, kindergarten, schule, elternabend, hausaufgaben, spielplatz, kindergeburtstag, turnbeutel, schwimmkurs, abholen, betreuung, spielzeug, basteln, ranzen, taschengeld, ausflug, schulheft"],
  ["schule lernen studium uni kurs weiterbildung ausbildung", "hausaufgaben, klassenarbeit, prüfung, lernen, referat, zeugnis, vokabeln, elternabend, lehrer, schulheft, stundenplan, unterricht, kurs, seminar, klausur, bibliothek, anmeldung"],
  ["gesundheit arzt medizin ärzte", "arzt, zahnarzt, termin beim arzt, rezept, apotheke, tabletten, blutdruck, impfung, vorsorge, krankenkasse, überweisung, physiotherapie, augenarzt, blutabnahme, krankmeldung, brille, medikament"],
  ["finanzen geld bank steuer steuern versicherung rechnungen", "rechnung, überweisen, überweisung, bezahlen, steuererklärung, finanzamt, versicherung, konto, beitrag, mahnung, kündigung, vertrag, gehalt, quittung, beleg, rücksendung, erstattung, kredit, sparen, aktien"],
  ["arbeit beruf büro job firma schicht geschäft", "besprechung, meeting, kollege, chef, schicht, schichtbuch, bericht, präsentation, protokoll, übergabe, montage, reinraum, bewerbung, gespräch, projekt, frist, urlaubsantrag, schulung, sharepoint, excel"],
  ["sport fitness training trainieren studio", "training, trainieren, laufen, joggen, fitness, hanteln, kraftraum, rudern, radfahren, schwimmen, dehnen, workout, bankdrücken, kniebeugen, klimmzüge, protein, sportschuhe, trainingsplan"],
  ["smarthome smart home homeassistant hausautomation", "home assistant, automation, sensor, zigbee, wled, esp32, shelly, thermostat, dashboard, steckdose, rollladen, bewegungsmelder, alexa, router, lampe, szene, firmware, gateway"],
  ["elektronik basteln löten led", "löten, lötkolben, platine, esp32, arduino, sensor, widerstand, netzteil, led, wled, stecker, multimeter, gehäuse, kabel, batterie, akku, schaltung"],
  ["3ddruck druck drucken drucker stl", "3d-druck, drucken, filament, pla, petg, stl, düse, druckbett, slicer, bambu, support, druckteil, kalibrieren, druckplatte, modell"],
  ["haus bau renovierung renovieren umbau handwerk heimwerken baustelle reparatur", "streichen, bohren, dübel, handwerker, reparieren, reparatur, baumarkt, fliesen, laminat, tapete, silikon, wasserhahn, heizung, dachrinne, schrauben, steckdose, farbe, leiter, säge, elektriker, klempner"],
  ["heizung energie strom wasser photovoltaik", "heizung, wärmepumpe, pufferspeicher, holz, pellets, kessel, schornsteinfeger, zählerstand, stromzähler, solar, wechselrichter, wasserfilter, entlüften, thermostat, warmwasser, ofen"],
  ["urlaub reise reisen ferien trip camping", "urlaub, hotel, buchen, flug, koffer, packen, reisepass, ferienwohnung, camping, wohnmobil, zelt, mietwagen, ticket, visum, reiseversicherung, sonnencreme, maut, ausflug"],
  ["geburtstag geburtstage geschenke geschenk feier feste weihnachten", "geburtstag, geschenk, geschenke, karte, glückwunsch, gratulieren, einladung, feier, torte, weihnachten, adventskalender, christbaum, plätzchen, jubiläum, hochzeit, ostern, nikolaus, gutschein"],
  ["party partyverleih verleih vermietung gastro gastronomie veranstaltung event", "hüpfburg, verleih, vermieten, miete, kaution, aufbau, abbau, zapfanlage, bierbänke, pavillon, zelt, grill, geschirr, gläser, kunde, angebot, lieferung, buchung, fest, reservierung"],
  ["haustier haustiere hund katze tier tiere", "tierarzt, futter, hund, katze, leine, gassi, katzenstreu, impfung, wurmkur, käfig, aquarium, hundeschule, napf, fell, kaninchen, meerschweinchen"],
  ["kochen rezepte rezept essen küche backen", "kochen, backen, rezept, zutaten, auftauen, marinieren, teig, kuchen, grillen, mittagessen, abendessen, brot backen, einfrieren, vorkochen, gewürze, thermomix"],
  ["computer pc it technik handy laptop internet", "laptop, windows, update, backup, router, wlan, drucker, passwort, festplatte, server, nas, software, installieren, treiber, handy, akku, monitor, speicher, virenscanner"],
  ["behörde behörden amt ämter papierkram bürokratie dokumente", "antrag, rathaus, bürgeramt, ausweis, reisepass, formular, bescheid, finanzamt, landratsamt, führerschein, anmelden, ummelden, unterlagen, brief, post, frist, unterschrift, kündigen"],
  ["freunde kontakte termine treffen anrufe anrufen", "anrufen, zurückrufen, treffen, einladen, besuch, besuchen, verabreden, stammtisch, nachricht, absagen, zusagen, grillabend, telefonieren"],
  ["filme serien film serie kino fernsehen tv", "film, serie, staffel, kino, streaming, netflix, folge, trailer, fernseher, disney, anschauen, mediathek"],
  ["musik band instrument", "gitarre, klavier, probe, konzert, noten, playlist, üben, song, album, lautsprecher, stimmen, schlagzeug, chor"],
  ["bücher buch lesen hörbuch", "lesen, buch, hörbuch, bücherei, ausleihen, zurückgeben, kapitel, roman, ebook, kindle, vorlesen"],
  ["spiele gaming games spiel zocken", "spielen, steam, konsole, playstation, xbox, nintendo, mod, level, unity, controller, savegame, turnier, brettspiel"],
  ["fotos foto bilder kamera video", "fotos, bilder, kamera, album, fotobuch, ausdrucken, bearbeiten, speicherkarte, objektiv, stativ, video, schneiden, hochladen"],
  ["webseite website homepage internetseite", "domain, webseite, homepage, impressum, hosting, startseite, formular, google, seo, datenschutz, wordpress, inhalte, logo"],
];
// Schlägt Stichwörter vor: erst Hauptwörter aus den eigenen Aufgaben, dann die passende Liste. Gibt zurück, wie viele dazukamen.
const fillWords = () => {
  const f = U.cat, me = f.key, name = f.name.toLowerCase(), parts = [flat(name), ...name.split(/[^\p{L}\d]+/u).filter(w => w.length > 1)], list = s => String(s ?? "").toLowerCase().split(/[,;\n]+/).map(w => w.trim()).filter(Boolean);
  const own = live().filter(i => i.topic === me || (f.task && i.id === f.task)).flatMap(i => tokens((i.text.match(/\p{Lu}\p{L}{3,}/gu) ?? []).join(" ")));   // nur Hauptwörter und Namen
  const by = fit => THEMES.filter(([k]) => k.split(" ").some(k => parts.some(p => fit(p, k)))), long = (p, k) => k.length > 3 && p.length > 3;
  const theme = [by((p, k) => p === k), by((p, k) => long(p, k) && p.startsWith(k)), by((p, k) => long(p, k) && p.endsWith(k))].find(l => l.length)?.flatMap(t => list(t[1])) ?? [];
  const taken = new Set(S.cats.filter(c => keyOf(c) !== f.key && !c.off).flatMap(c => list(c.words))), have = list(f.words), n = have.length;
  for (const w of [...own, ...theme]) if (!have.includes(w) && !taken.has(w) && !parts.includes(w) && [...have, w].join(", ").length <= WORDS_MAX) have.push(w);
  f.words = have.join(", "); return have.length - n;
};
const askClaude = name => "https://claude.ai/new?q=" + encodeURIComponent(`Nenne mir 25 typische deutsche Stichwörter für Aufgaben der Kategorie „${name}“. Antworte nur mit den Wörtern in Kleinbuchstaben, durch Kommas getrennt.`);
const catFill = () => { const f = U.cat, name = f.name.trim(); f.err = ""; f.ask = false; if (!name) { f.err = "Gib der Kategorie zuerst einen Namen."; f.note = ""; return; } const n = fillWords(); f.ask = !n && !f.words; f.note = n ? n + (n === 1 ? " Wort ergänzt." : " Wörter ergänzt.") + " Lösch einfach, was nicht passt." : f.words ? "Mehr passende Wörter kenne ich nicht." : "Zu diesem Namen kenne ich keine Wörter. Claude kann dir welche nennen, die fügst du oben ein."; };
