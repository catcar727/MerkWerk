#!/usr/bin/env python3
"""Prüft im Emulator den Umstieg 1.7 (GitHub) -> Direkt 1.8 -> Play bzw. 1.7 -> Play mit Erhalt der Aufgaben, Erinnerungen und Kopplung.
Aufruf: test.py ueber-direkt|direkt-play   (apks/: alt.apk, direkt.apk, play.apk)
Läuft ohne Netz, damit der Abgleich nichts in die echte Datenbank schreibt."""
import json, os, re, subprocess, sys, time, urllib.request
import websocket
A = 'de.hitzler.merkwerk'; OUT = 'out'; os.makedirs(OUT, exist_ok=True); fehler = []
CODE = 'ABCDEFGHJKMNPQRSTUVW'
def adb(*a, t=90): return subprocess.run(['adb', *a], capture_output=True, text=True, timeout=t).stdout
def sh(c): return adb('shell', c)
def ok(name, wert):
    print(('OK     ' if wert else 'FEHLER ') + name, flush=True)
    if not wert: fehler.append(name)
def bild(n): open(f'{OUT}/{n}.png', 'wb').write(subprocess.run(['adb', 'exec-out', 'screencap', '-p'], capture_output=True).stdout)

class Seite:
    """Spricht mit der WebView (auf google_apis-Emulatoren ist ihr Debug-Anschluss offen)."""
    def __init__(s):
        for _ in range(40):
            pid = sh(f'pidof {A}').strip()
            if pid and f'webview_devtools_remote_{pid}' in sh('cat /proc/net/unix'):
                adb('forward', 'tcp:9222', f'localabstract:webview_devtools_remote_{pid}')
                try:
                    t = [x for x in json.load(urllib.request.urlopen('http://localhost:9222/json', timeout=5)) if x['type'] == 'page']
                    s.ws = websocket.create_connection(t[0]['webSocketDebuggerUrl'], suppress_origin=True, timeout=30); s.n = 0; return
                except Exception as e: print('warte', e)
            time.sleep(1)
        raise SystemExit('WebView nicht erreichbar')
    def js(s, c):
        s.n += 1; s.ws.send(json.dumps({'id': s.n, 'method': 'Runtime.evaluate', 'params': {'expression': c, 'returnByValue': True, 'awaitPromise': True}}))
        while True:
            r = json.loads(s.ws.recv())
            if r.get('id') == s.n: return r['result'].get('result', {}).get('value', r['result'].get('exceptionDetails'))

def start():
    sh(f'am force-stop {A}'); time.sleep(1); sh(f'am start -W -n {A}/.MainActivity'); p = Seite(); time.sleep(4); return p
def version(): return re.findall(r'version(?:Name|Code)=(\S+)', sh(f'dumpsys package {A}'))
def install(f):
    sh('input keyevent HOME'); time.sleep(1)  # Android 17 öffnet eine App nach dem Update von selbst wieder, wenn sie gerade vorn war
    r = subprocess.run(['adb', 'install', '-r', f'apks/{f}.apk'], capture_output=True, text=True); ok(f'{f}.apk installiert ({r.stdout.strip()[-60:]}{r.stderr.strip()[-200:]})', 'Success' in r.stdout)
def wecker(): return sh('dumpsys alarm').count(f'{A}/.Receiver') + len(re.findall(r'\*walarm\*:ALARM', sh('dumpsys alarm')))
def jobs(): return len(re.findall(A + r'/\.SyncJob', sh('dumpsys jobscheduler')))
def meldungen(): return sh('dumpsys notification --noredact')
STAND = "JSON.stringify({items:[...S.items].sort((a,b)=>a.id-b.id).map(plain),cats:S.cats.map(plain),learn:S.learn?plain(S.learn):'',timer:S.timer,opt:{notify:S.opt.notify,sound:S.opt.sound,allday:S.opt.allday},link:LK().code,gone:S.gone})"
ZU = "$('#news').hidden||ACT.newsend();U.sheet=null;sheet();done();1"

weg = sys.argv[1]
adb('root'); time.sleep(3); adb('wait-for-device'); sdk = int(sh('getprop ro.build.version.sdk'))
print('Android', sh('getprop ro.build.version.release').strip(), '· API', sdk)
sh('settings put global window_animation_scale 0'); sh('svc wifi disable'); sh('svc data disable'); time.sleep(4)
sh('logcat -c')
install('alt'); print(version()); sh(f'pm grant {A} android.permission.POST_NOTIFICATIONS')
p = start(); bild('1-alt-start'); p.js(ZU)
# Eigene Kategorie, Aufgaben aller Art, eine gelöschte, geänderte Einstellungen
p.js("U.cat=catForm(null);U.cat.name='Garten';U.cat.words='rasen, hecke';ACT.catsave();done()")
for t in ('Rasen mähen morgen 18 Uhr', 'Jeden Montag Backup prüfen', 'Wichtig: Steuer am 24.12.', 'Ohne Termin "ä" <b>', 'Schon fertig', 'Wird gelöscht'):
    p.js(f"q.value={json.dumps(t)};ACT.add();done()"); time.sleep(.3)
p.js("change(S.items.find(i=>i.text=='Schon fertig').id,finish);S.items=S.items.filter(i=>i.text!='Wird gelöscht');S.opt.allday='08:15';S.timer={min:40,end:null};done()"); time.sleep(1)
p.ws.close(); sh(f'am force-stop {A}'); time.sleep(1)
# Kopplung eintragen, wie sie nach dem Verbinden mit dem PC gespeichert ist
f = f'/data/data/{A}/shared_prefs/merkwerk.xml'; x = sh(f'cat {f}')
x = re.sub(r'\s*<string name="link">.*?</string>', '', x).replace('</map>', '<string name="link">{&quot;code&quot;:&quot;' + CODE + '&quot;}</string></map>')
open('prefs.xml', 'w').write(x); adb('push', 'prefs.xml', '/data/local/tmp/prefs.xml'); sh(f'cat /data/local/tmp/prefs.xml > {f}')
p = start(); vor = json.loads(p.js(STAND)); print('vorher', json.dumps(vor, ensure_ascii=False)); bild('2-alt-liste')
ok('Stand vor dem Umstieg', len(vor['items']) == 5 and len(vor['gone']) >= 1 and any('Garten' in c for c in vor['cats']) and vor['link'] == CODE and vor['timer']['min'] == 40)
p.js(ZU); p.ws.close(); time.sleep(1); ok('Wecker und Abgleich geplant', wecker() > 0 and jobs() > 0)

def pruefe(name, u, erster=True):
    time.sleep(5); ok(f'{name}: Wecker und Abgleich nach dem Update ohne Öffnen wieder geplant', wecker() > 0 and jobs() > 0)
    p = start(); print(name, version()); bild(f'{name}-start')
    if erster: ok(f'{name}: Neuigkeiten zu 1.8 erscheinen', p.js("!$('#news').hidden") and '1.8' in p.js("$('#newsT').innerText")); print('  ', p.js("$('#newsT').innerText"))
    nach = json.loads(p.js(STAND)); ok(f'{name}: Aufgaben, Kategorien, Einstellungen und Kopplung erhalten', nach == vor)
    if nach != vor: print('nachher', json.dumps(nach, ensure_ascii=False))
    ok(f'{name}: Benachrichtigungen weiter erlaubt', p.js('N.notifOk()') is True)
    p.js("$('#news').hidden||ACT.newsend();done()"); time.sleep(3); f = p.js('U.sheet'); ok(f'{name}: Umzugshinweis {"erscheint" if u else "erscheint nicht"} ({f})', (f == 'move') == u); bild(f'{name}-hinweis')
    if u:
        print('  ', p.js("$('#sheet').innerText"))
        p.js("$('[data-c=moveSent]').click()"); time.sleep(1); ok(f'{name}: Adresse geschickt merkt sich', p.js('localStorage.moveSent') == '1' and p.js("$('[data-c=moveSent]').checked") is True)
        p.js("$('[data-a=mvplay]').scrollIntoView()"); time.sleep(1); bild(f'{name}-hinweis-2')
    p.js(ZU + ";U.view='set';draw()"); time.sleep(1); t = p.js("$('#settings').innerText")
    ok(f'{name}: Einstellungen passen', all((w in t) == u for w in ('Umzug in den Play Store', 'Beim Start nach Updates suchen', 'Updates installieren', 'Danach automatisch neu starten')) and ('Über Google Play' in t.replace('und über Google', '')) != u)
    p.js("[...document.querySelectorAll('.sec-t')].find(e=>e.textContent=='Updates').scrollIntoView()"); time.sleep(1); bild(f'{name}-einstellungen')
    ok(f'{name}: Selbst-Update {"da" if u else "weg"}', (p.js("typeof N.checkUpdate") == 'function') == u)
    p.js("open('priv')"); ok(f'{name}: Datenschutztext passt', ('GitHub' in p.js("$('#sheet').innerText")) == u); bild(f'{name}-datenschutz')
    for ansicht in ('cal', 'timer', 'list'): p.js(f"{ZU};U.view='{ansicht}';draw()"); time.sleep(1); bild(f'{name}-{ansicht}')
    p.js("ACT.form();readDraft('Test Fenster morgen 9 Uhr');bodyOnly()"); time.sleep(1); bild(f'{name}-neu'); p.js("U.draft=null;" + ZU)
    # Neue Aufgabe, Erinnerung und Speichern
    p.js(f"S.items=[{{...make('Klingelt {name}'),day:today(),time:Date.now()+15000}},...S.items];done()"); p.ws.close(); sh('input keyevent HOME'); time.sleep(30)
    m = meldungen(); ok(f'{name}: neue Erinnerung meldet sich', f'Klingelt {name}' in m); ok(f'{name}: Ton der Erinnerung stimmt', f'android.resource://{A}/' in m)
    p = start(); ok(f'{name}: neue Aufgabe gespeichert', p.js(f"S.items.some(i=>i.text=='Klingelt {name}')") is True)
    if u: time.sleep(3); ok(f'{name}: zweiter Start ohne Hinweis', p.js('U.sheet') is None)
    vor.update(json.loads(p.js(STAND))); p.ws.close()

def protokoll(art, wert, tb):
    print(''.join(__import__('traceback').format_exception(art, wert, tb))); print('\n'.join([l for l in sh('logcat -d').splitlines() if re.search(A + '|FATAL', l)][-60:]))
sys.excepthook = protokoll
if weg == 'ueber-direkt':
    install('direkt'); pruefe('direkt', True)
    # Erinnerung, die erst nach dem Wechsel zur Play-Fassung fällig wird, ohne dass die App geöffnet wird
    p = start(); p.js("S.items=[{...make('Ueber den Umstieg'),day:today(),time:Date.now()+40000},...S.items];done()"); vor.update(json.loads(p.js(STAND))); p.ws.close()
    install('play'); time.sleep(50); ok('Erinnerung überlebt den Umstieg ungeöffnet', 'Ueber den Umstieg' in meldungen()); pruefe('play', False, erster=False)
else:
    install('play'); pruefe('play', False)
r = sh(f'dumpsys package {A}').split('requested permissions:')[1].split('User 0')[0]
ok('play: keine Update-Berechtigungen', not re.search('REQUEST_INSTALL|UPDATE_PACKAGES|SYSTEM_ALERT', r))
abst = [l for l in sh('logcat -d').splitlines() if A in l and re.search('AndroidRuntime|ANR in|Fatal signal', l)]  # nur diese App, Google-Dienste im Emulator stürzen manchmal selbst ab
ok('keine Abstürze', not abst); print('\n'.join(abst[:20]))
print('ERGEBNIS', 'alles in Ordnung' if not fehler else f'{len(fehler)} Fehler: ' + '; '.join(fehler)); sys.exit(bool(fehler))
