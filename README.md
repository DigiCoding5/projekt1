# Landingpage Gesundheitscoaching

Eine einzelne Landingpage mit Impressum und Datenschutz – reines HTML, CSS und etwas JavaScript.
Kein Framework, kein Build-Schritt. Veröffentlicht über GitHub Pages.

> **Achtung:** Diese Version ist eine **Testversion mit Platzhaltern** (alles in `[eckigen Klammern]`).
> Vor dem Livegang müssen alle Platzhalter ersetzt und Impressum sowie Datenschutz rechtlich geprüft werden.
> Heikle Stellen sind im Code mit `<!-- PRÜFEN: ... -->` markiert.

## Dateien

| Datei | Inhalt |
|---|---|
| `index.html` | Die Landingpage mit allen Abschnitten |
| `impressum.html` | Impressum |
| `datenschutz.html` | Datenschutzerklärung (Entwurf) |
| `css/style.css` | Gestaltung – **Farben ganz oben** unter `:root` |
| `js/main.js` | Blendet den Handy-Button aus, wenn ein anderer Buchungsbutton sichtbar ist |
| `images/` | Bilder (Platzhalter `platzhalter-portrait.svg`, Favicon) |
| `sitemap.xml`, `robots.txt` | Für Suchmaschinen |
| `vorschau.ps1` | Startet eine lokale Vorschau |

## Texte ändern

1. `index.html` in VS Code öffnen.
2. Mit **Strg+F** nach dem Text suchen, den du ändern willst, und ihn direkt überschreiben.
3. Alle offenen Platzhalter findest du mit **Strg+Umschalt+F** und der Suche nach `[` bzw. `PRÜFEN`.

**Buchungslink:** Der Link `https://example.com/termin-buchen` kommt 4-mal vor.
Ersetze ihn überall mit **Strg+H** („Alle ersetzen“) durch deinen echten Link (z. B. Cal.com).

**Bitte beachten:** keine Heilversprechen. Formuliere über Begleitung, Gewohnheiten und Wohlbefinden –
nicht über das Erkennen, Heilen oder Lindern von Krankheiten.

## Bilder ändern

1. Eigenes Foto als **WebP** speichern (z. B. mit [squoosh.app](https://squoosh.app), Breite ca. 1200 px, Qualität ~75).
2. Datei in den Ordner `images/` legen, z. B. `images/portrait.webp`.
3. In `index.html` `images/platzhalter-portrait.svg` durch `images/portrait.webp` ersetzen und
   `width`/`height` an die echten Pixelmaße anpassen. Den `alt`-Text beschreibend formulieren
   (z. B. „Porträt von Vorname Nachname“).

## Lokal ansehen

Im Terminal von VS Code im Projektordner:

```powershell
powershell -ExecutionPolicy Bypass -File .\vorschau.ps1
```

Dann im Browser <http://localhost:8080> öffnen. Beenden mit **Strg+C**.

## Speichern und hochladen (Branch `entwicklung`)

Gearbeitet wird immer auf dem Branch `entwicklung`. `main` ist der Live-Stand.

```powershell
git switch entwicklung
git add .
git commit -m "Kurze Beschreibung der Änderung"
git push
```

## Live stellen (Merge auf `main`)

Erst wenn alles geprüft ist:

```powershell
git switch main
git pull
git merge entwicklung
git push
git switch entwicklung
```

GitHub Pages veröffentlicht `main` nach ein bis zwei Minuten automatisch.
Live-Adresse (nach Aktivierung): <https://digicoding5.github.io/projekt1/>

**GitHub Pages einmalig aktivieren:** Auf GitHub im Repository → *Settings* → *Pages* →
*Source: Deploy from a branch* → Branch `main`, Ordner `/ (root)` → *Save*.
