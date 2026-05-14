#!/usr/bin/env bash
# Baut WMANWikiViewer (Release) und erzeugt eine komprimierte DMG mit der .app.
# Voraussetzung: Vollständiges Xcode (nicht nur CLT), siehe README.

set -euo pipefail

ROOT="$(cd "$(dirname "$0")" && pwd)"
cd "$ROOT"

# xcodebuild braucht die volle Xcode-Installation, nicht nur „Command Line Tools“.
DEVROOT="$(xcode-select -p 2>/dev/null || true)"
if [[ "${DEVROOT}" == "/Library/Developer/CommandLineTools" ]]; then
  echo "" >&2
  echo "Aktuell zeigt xcode-select auf die Command Line Tools, nicht auf Xcode." >&2
  echo "Aktiver Pfad: ${DEVROOT}" >&2
  echo "" >&2
  if [[ -d "/Applications/Xcode.app/Contents/Developer" ]]; then
    echo "Beheben (einmalig, Admin-Passwort):" >&2
    echo "  sudo xcode-select -s /Applications/Xcode.app/Contents/Developer" >&2
  else
    echo "Xcode.app nicht unter /Applications gefunden." >&2
    echo "Bitte Xcode aus dem App Store installieren, starten (Lizenz), dann:" >&2
    echo "  sudo xcode-select -s /Pfad/zur/Xcode.app/Contents/Developer" >&2
  fi
  echo "" >&2
  echo "Prüfen: xcode-select -p   und   xcodebuild -version" >&2
  exit 1
fi

if ! xcodebuild -version >/dev/null 2>&1; then
  echo "" >&2
  echo "xcodebuild ist nicht lauffähig (Lizenz? unvollständige Xcode-Installation?)." >&2
  echo "Aktiver Developer-Pfad: ${DEVROOT:-unbekannt}" >&2
  echo "Hilfe: Xcode einmal starten, ggf. sudo xcodebuild -license accept" >&2
  exit 1
fi

DERIVED="${ROOT}/build_dmg"
APP="${DERIVED}/Build/Products/Release/WMANWikiViewer.app"
DMG_NAME="WMANWikiViewer-macOS.dmg"
DMG_PATH="${ROOT}/${DMG_NAME}"

echo "==> Clean derived data"
rm -rf "${DERIVED}"

echo "==> xcodebuild Release"
xcodebuild \
  -scheme WMANWikiViewer \
  -configuration Release \
  -derivedDataPath "${DERIVED}" \
  build

if [[ ! -d "${APP}" ]]; then
  echo "Fehler: ${APP} nicht gefunden." >&2
  exit 1
fi

echo "==> Ad-hoc codesign (lokal testen)"
codesign --force --deep --sign - "${APP}" 2>/dev/null || {
  echo "Hinweis: codesign übersprungen oder fehlgeschlagen (optional)."
}

echo "==> DMG erstellen: ${DMG_PATH}"
rm -f "${DMG_PATH}"

# UDZO = komprimiertes read-only DMG; -srcfolder packt die .app als Inhalt des Volumes
hdiutil create \
  -volname "WMAN Wiki Viewer" \
  -srcfolder "${APP}" \
  -ov \
  -format UDZO \
  "${DMG_PATH}"

echo "Fertig: ${DMG_PATH}"
open -R "${DMG_PATH}" 2>/dev/null || true
