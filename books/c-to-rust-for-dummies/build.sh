#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "$0")" && pwd)"
REPO_ROOT="$(cd "$ROOT_DIR/../.." && pwd)"
TOKENS_CSS="$REPO_ROOT/.design-env/generated/web/tokens.css"
DIST_DIR="$ROOT_DIR/dist"
OUT_EPUB="$DIST_DIR/c-to-rust-for-dummies.epub"
COPY_DOWNLOADS=0

if [[ "${1:-}" == "--copy-downloads" ]]; then
  COPY_DOWNLOADS=1
fi

mkdir -p "$DIST_DIR"

# Render cover.svg to crisp 1600x2400 PNG via headless Chrome if missing or outdated
if [[ ! -f "$ROOT_DIR/assets/cover.png" || "$ROOT_DIR/assets/cover.svg" -nt "$ROOT_DIR/assets/cover.png" ]]; then
  CHROME="/Applications/Google Chrome.app/Contents/MacOS/Google Chrome"
  if [[ -x "$CHROME" ]]; then
    TMP_HTML="$(mktemp /tmp/c-to-rust-cover-XXXXXX.html)"
    cat > "$TMP_HTML" <<EOF
<!DOCTYPE html>
<html><head><meta charset="utf-8"><style>
html, body { margin: 0; padding: 0; width: 1600px; height: 2400px; overflow: hidden; background: #FFD200; }
img { width: 1600px; height: 2400px; display: block; }
</style></head><body><img src="file://$ROOT_DIR/assets/cover.svg"/></body></html>
EOF
    "$CHROME" --headless=new --disable-gpu --window-size=1600,2400 --force-device-scale-factor=1 \
      --screenshot="$ROOT_DIR/assets/cover.png" "file://$TMP_HTML" >/dev/null 2>&1
    rm -f "$TMP_HTML"
  fi
fi

# Combine compiled design-workbench tokens.css + book.css into one self-contained EPUB3 stylesheet
COMBINED_CSS="$(mktemp /tmp/c-to-rust-epub-XXXXXX.css)"
trap 'rm -f "$COMBINED_CSS"' EXIT

if [[ -f "$TOKENS_CSS" ]]; then
  cat "$TOKENS_CSS" "$ROOT_DIR/styles/book.css" > "$COMBINED_CSS"
else
  cat "$ROOT_DIR/styles/book.css" > "$COMBINED_CSS"
fi

pandoc \
  "$ROOT_DIR/book.yaml" \
  "$ROOT_DIR/chapters/00-introduction.md" \
  "$ROOT_DIR/chapters/01-part1-why-translation-is-not-enough.md" \
  "$ROOT_DIR/chapters/02-part2-outparams-and-unions.md" \
  "$ROOT_DIR/chapters/03-part3-rustc-soundness.md" \
  "$ROOT_DIR/chapters/04-part4-part-of-tens.md" \
  "$ROOT_DIR/chapters/05-appendix-limits-and-sources.md" \
  "$ROOT_DIR/chapters/06-appendix-b-math-and-ontology.md" \
  --from=markdown+pipe_tables+fenced_code_blocks+backtick_code_blocks+fenced_divs+footnotes+implicit_figures \
  --to=epub3 \
  --lua-filter="$ROOT_DIR/scripts/dummies-layout.lua" \
  --split-level=2 \
  --toc \
  --toc-depth=2 \
  --css="$COMBINED_CSS" \
  --epub-cover-image="$ROOT_DIR/assets/cover.png" \
  --resource-path="$ROOT_DIR/chapters:$ROOT_DIR/assets:$ROOT_DIR" \
  --syntax-highlighting=monochrome \
  --output="$OUT_EPUB"

echo "Built: $OUT_EPUB"

if [[ "$COPY_DOWNLOADS" -eq 1 ]]; then
  cp "$OUT_EPUB" "$HOME/Downloads/c-to-rust-for-dummies.epub"
  echo "Copied: $HOME/Downloads/c-to-rust-for-dummies.epub"
fi
