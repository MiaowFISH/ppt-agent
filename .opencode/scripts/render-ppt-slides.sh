#!/usr/bin/env bash
set -euo pipefail

if [[ $# -lt 2 || $# -gt 3 ]]; then
  echo "Usage: $0 <input.pptx> <output-dir> [dpi]" >&2
  exit 1
fi

INPUT_PPTX="$1"
OUTPUT_DIR="$2"
DPI="${3:-220}"

if [[ ! -f "$INPUT_PPTX" ]]; then
  echo "Input file not found: $INPUT_PPTX" >&2
  exit 1
fi

if ! command -v soffice >/dev/null 2>&1; then
  echo "Missing required command: soffice" >&2
  exit 1
fi

if ! command -v pdftoppm >/dev/null 2>&1; then
  echo "Missing required command: pdftoppm" >&2
  exit 1
fi

mkdir -p "$OUTPUT_DIR"
rm -f "$OUTPUT_DIR"/slide-*.png

WORK_DIR="$(mktemp -d)"
cleanup() {
  rm -rf "$WORK_DIR"
}
trap cleanup EXIT

PDF_BASENAME="$(basename "${INPUT_PPTX%.*}").pdf"

soffice --headless --convert-to pdf --outdir "$WORK_DIR" "$INPUT_PPTX" >/dev/null

PDF_PATH="$WORK_DIR/$PDF_BASENAME"
if [[ ! -f "$PDF_PATH" ]]; then
  echo "Failed to render PDF from PPTX" >&2
  exit 1
fi

pdftoppm -png -r "$DPI" "$PDF_PATH" "$WORK_DIR/render"

shopt -s nullglob
RENDERED_FILES=("$WORK_DIR"/render-*.png)
if [[ ${#RENDERED_FILES[@]} -eq 0 ]]; then
  echo "No slide images were produced" >&2
  exit 1
fi

index=1
for rendered in "${RENDERED_FILES[@]}"; do
  printf -v number "%03d" "$index"
  mv "$rendered" "$OUTPUT_DIR/slide-$number.png"
  index=$((index + 1))
done

echo "Rendered $((index - 1)) slide image(s) into $OUTPUT_DIR"
