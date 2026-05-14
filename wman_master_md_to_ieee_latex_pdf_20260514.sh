#!/usr/bin/env bash
# Konvertiert wman_master.md nach IEEEtran (IEEE-typisches Layout) via Pandoc + XeLaTeX.
# Entfernt eingebettete YAML-Metadaten im Fließtext (sonst landet \usepackage im Body).
# Erzeugt wman_master_ieee.tex und wman_master_ieee.pdf im Skript-Verzeichnis.

set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$ROOT"

# Fehlende Abbildungen: minimale 1×1-PNGs, damit xelatex nicht abbricht
mkdir -p figures
PNG1X1_B64="iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAYAAAAfFcSJAAAADUlEQVR42mP8z8BQDwAEhQGAhKmMIQAAAABJRU5ErkJggg=="
for f in wman_step_responses.png wman_bandwidth_hierarchy.png wman_sensor_hierarchy.png wman_sensor_loop_assignment.png; do
  if [[ ! -f "figures/$f" ]]; then
    python3 -c "import base64,sys; open(sys.argv[1],'wb').write(base64.b64decode(sys.argv[2]))" "figures/$f" "$PNG1X1_B64"
  fi
done

SRC="wman_master.md"
STEM="wman_master_ieee"
TEX_OUT="${STEM}.tex"
PDF_OUT="${STEM}.pdf"
BODY="$(mktemp "${TMPDIR:-/tmp}/wman_ieee_body.XXXXXX.md")"
META="$(mktemp "${TMPDIR:-/tmp}/wman_ieee_pandoc_meta.XXXXXX.yaml")"
cleanup() { rm -f "$BODY" "$BODY.keys" "$META"; }
trap cleanup EXIT

python3 - "$SRC" "$BODY" <<'PY'
import re, sys

src_path, body_path = sys.argv[1], sys.argv[2]
text = open(src_path, encoding="utf-8").read()

if not text.startswith("---"):
    open(body_path, "w", encoding="utf-8").write(text)
    sys.exit(0)

m = re.match(r"^---\n(.*?)\n---\n", text, re.DOTALL)
if not m:
    open(body_path, "w", encoding="utf-8").write(text)
    sys.exit(0)

first_yaml, rest = m.group(1), text[m.end() :]


def yamlish_line(s: str) -> bool:
    s = s.strip()
    if not s or s.startswith("#"):
        return False
    if ":" not in s:
        return False
    return bool(re.match(r"^[\w.-]+:", s))


lines = rest.splitlines(keepends=True)
out: list[str] = []
i = 0
while i < len(lines):
    if lines[i].strip() != "---":
        out.append(lines[i])
        i += 1
        continue
    j = i + 1
    while j < len(lines) and not lines[j].strip():
        j += 1
    if j < len(lines) and yamlish_line(lines[j]):
        k = j
        while k < len(lines) and lines[k].strip() != "---":
            k += 1
        if k < len(lines) and lines[k].strip() == "---":
            i = k + 1
            continue
    out.append(lines[i])
    i += 1

open(body_path, "w", encoding="utf-8").write("".join(out))

meta = {}
for line in first_yaml.splitlines():
    if not yamlish_line(line):
        continue
    key, _, val = line.partition(":")
    key = key.strip()
    val = val.strip()
    if (val.startswith('"') and val.endswith('"')) or (val.startswith("'") and val.endswith("'")):
        val = val[1:-1]
    meta[key] = val

open(body_path + ".keys", "w", encoding="utf-8").write(
    meta.get("title", "")
    + "\n"
    + meta.get("subtitle", "")
    + "\n"
    + meta.get("author", "")
    + "\n"
    + meta.get("date", "")
)
PY

# Metadaten aus erstem YAML-Block (von Hilfsdatei)
TITLE="$(sed -n '1p' "$BODY.keys" 2>/dev/null || true)"
SUB="$(sed -n '2p' "$BODY.keys" 2>/dev/null || true)"
AUTHOR="$(sed -n '3p' "$BODY.keys" 2>/dev/null || true)"
DATE="$(sed -n '4p' "$BODY.keys" 2>/dev/null || true)"
rm -f "$BODY.keys"

TITLE_ESC="$(printf '%s' "$TITLE" | sed 's/\\/\\\\/g; s/"/\\"/g')"
SUB_ESC="$(printf '%s' "$SUB" | sed 's/\\/\\\\/g; s/"/\\"/g')"
AUTHOR_ESC="$(printf '%s' "$AUTHOR" | sed 's/\\/\\\\/g; s/"/\\"/g')"
DATE_ESC="$(printf '%s' "$DATE" | sed 's/\\/\\\\/g; s/"/\\"/g')"

cat >"$META" <<EOF
title: "$TITLE_ESC"
subtitle: "$SUB_ESC"
author: "$AUTHOR_ESC"
date: "$DATE_ESC"
lang: de
documentclass: IEEEtran
classoption:
  - journal
  - onecolumn
papersize: a4
fontsize: 12pt
toc: true
toc-depth: 3
numbersections: true
geometry: false
EOF

INCLUDE_TEX="$ROOT/wman_master_ieee_pandoc_include_20260514.tex"
if [[ ! -f "$INCLUDE_TEX" ]]; then
  echo "Fehlt: $INCLUDE_TEX" >&2
  exit 1
fi

INC_ARGS=(--include-in-header="$INCLUDE_TEX")

echo "==> Pandoc: Markdown (bereinigt) -> LaTeX (IEEEtran)"
pandoc "$BODY" \
  --metadata-file="$META" \
  "${INC_ARGS[@]}" \
  --standalone \
  --from=markdown+yaml_metadata_block \
  --to=latex \
  --output="$TEX_OUT" \
  --pdf-engine=xelatex \
  --resource-path="$ROOT" \
  -V lang=de

echo "==> Pandoc + xelatex: -> $PDF_OUT"
pandoc "$BODY" \
  --metadata-file="$META" \
  "${INC_ARGS[@]}" \
  --standalone \
  --from=markdown+yaml_metadata_block \
  --to=pdf \
  --output="$PDF_OUT" \
  --pdf-engine=xelatex \
  --pdf-engine-opt=-interaction=nonstopmode \
  --pdf-engine-opt=-halt-on-error \
  --resource-path="$ROOT" \
  -V lang=de

echo "==> Fertig: $ROOT/$PDF_OUT"
