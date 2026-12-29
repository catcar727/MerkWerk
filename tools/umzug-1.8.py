"""Macht aus dem zerlegten Projekt der GitHub-Fassung 1.7 (apktool) die Fassung 1.8.
Aufruf: python3 -I umzug-1.8.py <projektordner> play              Play-Fassung ohne eigenen Updater
        python3 -I umzug-1.8.py <projektordner> direkt <link>     letzte GitHub-Fassung mit Umzugshinweis"""
import os, re, sys
R, ART = sys.argv[1], sys.argv[2]; assert ART in ('play', 'direkt')
S = R + '/smali/de/hitzler/merkwerk/'
def rd(p): return open(p, encoding='utf-8').read()
def wr(p, s): open(p, 'w', encoding='utf-8').write(s)
def sub1(s, a, b):
    assert s.count(a) == 1, (a[:90], s.count(a)); return s.replace(a, b)
def rm_method(s, name):
    s, n = re.subn(r'\.method (?:[^\n]* )?' + re.escape(name) + r'\([^\n]*\n.*?\.end method\n\n?', '', s, flags=re.S); assert n == 1, (name, n); return s

P = R + '/assets/app.js'; j = rd(P)
j = sub1(j, 'version: () => "1.7"', 'version: () => "1.8"')
KREISE = '<circle class="m" cx="60" cy="60" r="38"/><path class="a pulse" d="M50 42l28 18-28 18z"/>'
def neu(t, p):
    global j
    i = j.index('  { v: "1.7", tag: "Version 1.7"'); j = j[:i] + '  { v: "1.8", tag: "Version 1.8", t: "%s", p: "%s", a: `%s` },\n' % (t, p, KREISE) + j[i:]

if ART == 'play':
    # --- Java-Teil: eigener Updater und Neustart nach dem Update raus
    B = 'MainActivity$Bridge'; b = rd(S + B + '.smali')
    for i in (3, 8):
        f = S + B + '$$ExternalSyntheticLambda%d.smali' % i
        acc = re.search(r'MainActivity\$Bridge;->(\$r8\$lambda\$[^(]+)\(', rd(f)).group(1); b = rm_method(b, acc); os.remove(f)
    for m in ('lambda$checkUpdate$5', 'lambda$installUpdate$6', 'checkUpdate', 'installUpdate', 'askInstall', 'installOk', 'askOverlay', 'overlayOk'): b = rm_method(b, m)
    wr(S + B + '.smali', b)
    m = rd(S + 'MainActivity.smali'); m, n = re.subn(r'\.field static final CHANNEL:[^\n]*\n\n?', '', m); assert n == 1; wr(S + 'MainActivity.smali', m)
    os.remove(S + 'InstallReceiver.smali')
    # Nach einem Update weiter Erinnerungen, Widget und Abgleich auffrischen, aber nicht mehr selbst öffnen
    r = rd(S + 'Receiver.smali'); a = r.index('    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z', r.index('SyncJob;->schedule(')); e = r.index('    :cond_8\n    :goto_1\n', a)
    r = r[:a] + r[e:].replace('    :cond_8\n', '', 1); wr(S + 'Receiver.smali', r)
    for d, _, fs in os.walk(R + '/smali/de'):
        for f in fs:
            t = rd(d + '/' + f)
            for w in ('PackageInstaller', 'InstallReceiver;', 'canDrawOverlays', 'githubusercontent', 'canRequestPackageInstalls', 'Bridge$$ExternalSyntheticLambda3;', 'Bridge$$ExternalSyntheticLambda8;'): assert w not in t, (f, w)
    # --- Manifest
    x = rd(R + '/AndroidManifest.xml')
    for p in ('REQUEST_INSTALL_PACKAGES', 'UPDATE_PACKAGES_WITHOUT_USER_ACTION', 'SYSTEM_ALERT_WINDOW'): x = sub1(x, '    <uses-permission android:name="android.permission.%s"/>\n' % p, '')
    x = sub1(x, '        <receiver android:exported="false" android:name=".InstallReceiver"/>\n', '')
    for t in (' android:compileSdkVersion="37" android:compileSdkVersionCodename="17"', ' platformBuildVersionCode="37" platformBuildVersionName="17"'): x = sub1(x, t, '')
    wr(R + '/AndroidManifest.xml', x)
    # --- Oberfläche
    neu('Jetzt über Google Play', 'MerkWerk wird ab jetzt automatisch über Google Play aktualisiert. Deine Aufgaben, Kategorien und der Abgleich bleiben erhalten.')
    j = sub1(j, ', overlayOk: () => false, installOk: () => true', '')
    j = sub1(j, 'allday: "09:00", autoUpd: true }', 'allday: "09:00" }')
    j = sub1(j, ' upd: null, fb:', ' fb:')
    a = j.index('sec("Updates", '); e = j.index('\n', a)
    j = j[:a] + 'sec("Updates", act("store", "Über Google Play", "Neue Versionen kommen automatisch. Installiert ist " + VER, "Ansehen"))' + j[e:]
    j = sub1(j, '<h4>Updates</h4><p>MerkWerk liest dafür eine Versionsdatei bei GitHub.</p>', '<h4>Updates</h4><p>Kommen über Google Play. MerkWerk selbst sucht nicht danach.</p>')
    a = j.index('  upd: () => { const o = U.pkg;'); e = j.index('\n', a) + 1; j = j[:a] + j[e:]
    a = j.index(' inst() { N.askInstall(); }'); e = j.index('\n', a); j = j[:a] + ' store() { N.openUrl("https://play.google.com/store/apps/details?id=de.hitzler.merkwerk"); },' + j[e:]
    j = sub1(j, '"inst", "over", "link", "updnow", "updgo", ', '"store", "link", ')
    a = j.index('window.onUpdate = '); e = j.index('window.toast = toast;', a); j = j[:a] + j[e:]
    j = sub1(j, '  if (S.opt.autoUpd) N.checkUpdate();\n', '')
    for w in ('checkUpdate', 'installUpdate', 'askInstall', 'installOk', 'overlayOk', 'askOverlay', 'autoUpd', 'U.upd', 'U.pkg', 'updgo', 'updnow', 'GitHub'): assert w not in j, w
else:
    LINK = sys.argv[3]; assert re.fullmatch(r'https://play\.google\.com/apps/internaltest/\d{19}', LINK)
    neu('MerkWerk zieht um', 'Neue Versionen gibt es ab jetzt über Google Play. Das ist die letzte auf dem bisherigen Weg. Der Hinweis danach zeigt dir, wie es weitergeht.')
    j = sub1(j, 'sec("Updates", ', 'sec("Updates", act("move", "Umzug in den Play Store", "Adresse schicken und über Google Play installieren", "Ansehen") + ')
    j = sub1(j, 'eine Versionsdatei bei GitHub.</p>', 'eine Versionsdatei bei GitHub.</p><h4>Umzug zu Google Play</h4><p>Deine E-Mail-Adresse geht nur an Chris, wenn du sie selbst abschickst. Chris trägt sie bei Google Play als Tester ein.</p>')
    j = sub1(j, '  upd: () => { const o = U.pkg;', '''  move: () => { localStorage.moveSeen = VER; const s = !!localStorage.moveSent; return ["MerkWerk zieht um", `<p class="note">Neue Versionen gibt es ab jetzt nur noch über Google Play. Diese hier ist die letzte auf dem bisherigen Weg.</p><div class="fb-l">1 · Adresse schicken</div><p class="note">Schick Chris die E-Mail-Adresse, mit der du im Play Store angemeldet bist. Ohne sie bekommst du keine Updates mehr. Hast du sie schon geschickt, schalte einfach „Adresse geschickt“ ein.</p><button class="btn solid wide" data-a="mvmail">Adresse per E-Mail schicken</button><button class="btn wide" style="margin-top:10px" data-a="mvshare">Per WhatsApp oder anders schicken</button>${sw("moveSent", s, "Adresse geschickt", s ? "Der Hinweis erscheint nicht mehr von selbst" : "Bis dahin erscheint dieser Hinweis bei jedem Start")}<div class="fb-l">2 · Im Play Store installieren</div><p class="note">Sobald Chris dich freigeschaltet hat: Link öffnen, Einladung annehmen und installieren. Lösche diese App vorher nicht, dann bleiben deine Aufgaben und der Abgleich erhalten.</p><button class="btn wide" data-a="mvplay">Link zum Play Store öffnen</button><p class="note">Du findest das jederzeit unter Einstellungen, Updates. MerkWerk für Windows bleibt, wie es ist.</p>`]; },
  upd: () => { const o = U.pkg;''')
    j = sub1(j, ' inst() { N.askInstall(); }', ''' move() { open("move"); }, mvmail() { N.openUrl("mailto:challengerhellcat727@gmail.com?subject=" + encodeURIComponent("MerkWerk: Adresse für den Play Store") + "&body=" + encodeURIComponent(MOVE)); }, mvshare() { N.share(MOVE); }, mvplay() { N.openUrl("%s"); }, inst() { N.askInstall(); }''' % LINK)
    j = sub1(j, 'const ACT = {\n', 'const MOVE = "Hallo Chris,\\n\\nbitte schalte mich für MerkWerk im Play Store frei.\\n\\nMeine Google-E-Mail-Adresse (die aus dem Play Store): ";\nconst ACT = {\n')
    j = sub1(j, 'const ONLY = new Set([', 'const ONLY = new Set(["move", "mvmail", "mvshare", "mvplay", ')
    j = sub1(j, '  if (k === "fbdev") { U.fb.dev = on; return; }\n', '  if (k === "fbdev") { U.fb.dev = on; return; }\n  if (k === "moveSent") { localStorage.moveSent = on ? "1" : ""; return keepScroll(); }\n')
    j = sub1(j, '  let day = today();\n', '''  // Umzugshinweis bei jedem Start, bis die Adresse geschickt ist; nach dem Update auf jeden Fall einmal, damit alle den Play-Link sehen
  const t0 = Date.now(), iv = setInterval(() => { if ((localStorage.moveSent && localStorage.moveSeen === VER) || Date.now() - t0 > 90000) return clearInterval(iv); if ($("#splash") || document.hidden || !$("#news").hidden || U.sheet || document.activeElement === q) return; clearInterval(iv); open("move"); }, 700);
  let day = today();
''')
wr(P, j)
