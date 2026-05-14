# WMAN Wiki Viewer (macOS)

Kleine **native SwiftUI-App** zum Lesen von `wman_master.md`: Seitenleiste mit allen `#`-Überschriften, Suche, Lesefläche mit System-Markdown.

## Voraussetzungen

- **Xcode 15+** (nicht nur Command Line Tools) — unter *Xcode → Settings → Locations* muss **Command Line Tools** auf die Xcode-App zeigen, damit `xcodebuild` funktioniert.

### Fehler: `xcodebuild requires Xcode, but active developer directory … CommandLineTools`

Die Shell zeigt auf die CLT statt auf Xcode. **Einmalig** (Admin):

```bash
sudo xcode-select -s /Applications/Xcode.app/Contents/Developer
```

Danach prüfen:

```bash
xcode-select -p
# sollte enden mit …/Xcode.app/Contents/Developer

xcodebuild -version
```

Wenn Xcode woanders liegt: denselben Befehl mit dem passenden `…/Xcode.app/Contents/Developer`-Pfad verwenden. Das Skript `package-dmg.sh` erkennt die Situation und gibt diese Zeilen bei Bedarf direkt aus.

## Öffnen und starten

1. Doppelklick auf `WMANWikiViewer.xcodeproj` (liegt in diesem Ordner).
2. Scheme **WMANWikiViewer** wählen, **Run** (⌘R).

Die Datei `wman_master.md` wird per Projekt-Referenz aus dem **übergeordneten** Repo-Root eingebunden und als **Bundle-Ressource** kopiert.

## Terminal-Build (optional)

```bash
cd WMANWikiViewer
xcodebuild -scheme WMANWikiViewer -configuration Debug -derivedDataPath ./DerivedData build
open ./DerivedData/Build/Products/Debug/WMANWikiViewer.app
```

## DMG bauen (Release)

Skript im Ordner `WMANWikiViewer`:

```bash
cd WMANWikiViewer
chmod +x package-dmg.sh
./package-dmg.sh
```

Ergebnis: **`WMANWikiViewer-macOS.dmg`** im selben Ordner — enthält nur die `.app` (komprimiertes UDZO-Image). Nach Doppelklick das Volume öffnen und die App ins Programme-Verzeichnis ziehen (oder von dort starten).

**Hinweis:** Ohne Apple-Developer-Programm und **Notarisierung** zeigt Gatekeeper beim ersten Start ggf. eine Warnung — dann *Rechtsklick → Öffnen* oder unter *Systemeinstellungen → Datenschutz & Sicherheit* freigeben. Für Vertrieb an Dritte wäre **Signierung + Notarisierung** nötig.

## Hinweise

- **LaTeX** (`$…$`, `$$…$$`) wird von `AttributedString` nicht wie in Pandoc gerendert — für einen Technik-Test reicht das; später könnte man z. B. **MathJax in WKWebView** nachrüsten.
- Das doppelte YAML-Frontmatter in `wman_master.md` erscheint im ersten bzw. „Vorspann“-Block — das ist Inhalt der Quelldatei.
