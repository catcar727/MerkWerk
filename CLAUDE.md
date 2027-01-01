# MerkWerk: Arbeitsregeln für Claude

## Android-App: Updates nur noch über Google Play (seit 29.12.2026)

MerkWerk (`de.hitzler.merkwerk`) ist zu Google Play umgezogen. Neue Versionen gehen in den **internen Test** und nicht mehr über GitHub.
Stand beim Umzug: 1.8 (101008).

**Nicht mehr machen**
- Keine neue Android-Version über `latest.json`, `apk/` oder GitHub-Releases verteilen. Die Direkt-Fassung ist bei 1.8 (1008) eingefroren. Kein eigener Play-Workflow in diesem Repo: Der Zugang zu Google Play besteht nur im Repo Play-Upload.
- Keinen eigenen Updater und keine Berechtigungen `REQUEST_INSTALL_PACKAGES`, `UPDATE_PACKAGES_WITHOUT_USER_ACTION` oder `SYSTEM_ALERT_WINDOW` in die Play-Fassung einbauen. Das gilt auch, wenn in einem älteren Chat noch ein Quellcode mit Updater liegt.
- Nie in einen anderen Track als „Interner Test“ veröffentlichen. Die App soll nie öffentlich werden.

**Neue Version herausbringen**
1. Die Android-App liegt als zerlegtes Projekt (apktool) in `handy/projekt/`. Die Oberfläche steckt in `assets/app.js`, `core.js` und `app.css`. Neuigkeiten oben bei den Versionen in `NEWS` ergänzen. Der Versionscode muss über 101008 und über dem letzten im internen Test liegen (`1.9` ergibt 101009). Ressourcen-IDs in `res/values/public.xml` nicht ändern, der Erinnerungston hängt daran.
2. AAB bauen: `handy/werkzeuge.sh` holt die Werkzeuge, dann `handy/build.sh <kopie von handy/projekt> <version> <versionscode> <ausgabe> aab`. Benötigte Variablen stehen oben in den Skripten. Das AAB ist absichtlich **unsigniert**, ein Schlüssel oder das Laufwerk Z: wird nicht gebraucht.
3. Nicht mehr nachfragen: Chris hat am 30.12.2026 festgelegt, dass jede fertige Änderung ohne Rückfrage in den internen Test hochgeladen wird. Voraussetzung: Tests laufen durch. Danach Chris sagen, was hochgeladen wurde.
4. Im privaten Repo `catcar727/Play-Upload`: AAB nach `aab/` legen (altes AAB dieser App löschen), `freigaben/merkwerk.json` anpassen (`versionCode`, `name`, `notes`, `datei`, `sha256` und `"signieren": "merkwerk"`) und auf `main` bringen. Der Workflow `hochladen.yml` signiert das AAB und lädt es dann in den internen Test hoch.
5. Ergebnis des Workflows prüfen, erst dann als veröffentlicht melden.

Kein Schreibzugriff auf Play-Upload? Dann Chris das AAB mit Versionshinweisen geben und bitten, es im Claude-Projekt „Umzug Apps in PlayStore“ abzugeben. Dort wird es hochgeladen. Nicht auf GitHub-Updates ausweichen.

## Windows-Programm: unverändert über GitHub

`windows.json` (signiert) und `windows/` in diesem Repo. Nicht umgezogen, Updates laufen weiter wie bisher. Handy und PC gleichen über denselben Dienst ab, deshalb das Datenformat nur auf beiden Seiten zusammen ändern.

**Repo öffentlich lassen:** Das Windows-Programm und der Umzugshinweis der alten Android-Fassung (`latest.json`, `apk/`) laden von hier.

Schlüssel und Passwörter nie in ein Repo legen und nie in Texte schreiben. Den Signaturschlüssel nicht ersetzen: Er ist bei Google Play als App-Signaturschlüssel hinterlegt.
