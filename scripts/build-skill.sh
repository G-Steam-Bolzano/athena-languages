#!/usr/bin/env bash
# Genera il pacchetto della skill athena-languages dallo stesso contenuto
# (SKILL.md + references/ + fonti/) in tre forme:
#   - dist/athena-languages/      cartella da caricare su GEMINI e MISTRAL (upload cartella)
#   - athena-languages.skill      ZIP per CLAUDE (Upload skill)
#   - athena-languages.zip        ZIP per usi che richiedono estensione .zip
# Non entrano nel pacchetto: gli script, le guide gemini/ e mistral/, README,
# CHANGELOG e i file nascosti.
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
NAME="athena-languages"
OUT="$ROOT/$NAME.skill"
OUT_ZIP="$ROOT/$NAME.zip"
DIST="$ROOT/dist/$NAME"

# 1) Ricostruisci la cartella dist/athena-languages/ da zero
rm -rf "$DIST"
mkdir -p "$DIST/references/schede" "$DIST/fonti"
cp "$ROOT/SKILL.md" "$DIST/SKILL.md"
cp "$ROOT/references/"*.md "$DIST/references/"
cp "$ROOT/references/schede/"*.md "$DIST/references/schede/"
# documenti originali (PDF supportati sia da Claude sia da Gemini)
cp "$ROOT/fonti/"*.pdf "$DIST/fonti/" 2>/dev/null || true
# rimuovi file nascosti che farebbero fallire l'upload su Gemini
find "$DIST" -name '.DS_Store' -delete 2>/dev/null || true

# 2) Controlli minimi
grep -q "^name: $NAME$" "$DIST/SKILL.md" || { echo "ERRORE: name in SKILL.md diverso da $NAME" >&2; exit 1; }
for f in semaforo metodo criteri-e-livelli normativa; do
  [ -f "$DIST/references/$f.md" ] || { echo "ERRORE: manca references/$f.md" >&2; exit 1; }
done

# 2b) Requisiti Gemini/Mistral: solo file di testo e PDF, nessun file nascosto, dimensione < 100 MB
bad=$(find "$DIST" -type f ! -name '*.md' ! -name '*.pdf' | head -5)
[ -z "$bad" ] || { echo "ERRORE: file non ammessi (solo .md e .pdf):" >&2; echo "$bad" >&2; exit 1; }
hidden=$(find "$DIST" -name '.*' ! -path "$DIST" | head -5)
[ -z "$hidden" ] || { echo "ERRORE: file nascosti nel pacchetto:" >&2; echo "$hidden" >&2; exit 1; }
size_kb=$(du -sk "$DIST" | cut -f1)
[ "$size_kb" -lt 102400 ] || { echo "ERRORE: pacchetto oltre 100 MB ($size_kb KB)" >&2; exit 1; }

# 3) Genera gli ZIP a partire da dist/
rm -f "$OUT" "$OUT_ZIP"
( cd "$ROOT/dist" && zip -r -X "$OUT" "$NAME" -x '*.DS_Store' >/dev/null )
cp "$OUT" "$OUT_ZIP"

echo "Pronti:"
echo "  cartella Gemini/Mistral: $DIST  (upload cartella)"
echo "  pacchetto Claude       : $OUT   (Upload skill)"
echo "  zip generico           : $OUT_ZIP"
echo ""
echo "Contenuto:"
( cd "$ROOT/dist" && find "$NAME" -type f | sort )
