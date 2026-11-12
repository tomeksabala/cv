#!/usr/bin/env bash
# Build CV presets: PDFs go to build/pdf/<preset>.pdf, LaTeX by-products stay in build/
#   bash build.sh               # all presets
#   bash build.sh em-core sm-data
set -euo pipefail
cd "$(dirname "$0")"
mkdir -p build/pdf
presets=("$@")
[ ${#presets[@]} -eq 0 ] && presets=($(ls presets))
for p in "${presets[@]}"; do
  [ -f "presets/$p/preset.tex" ] || { echo "No preset: $p"; exit 1; }
  if xelatex -interaction=nonstopmode -halt-on-error -output-directory=build \
       -jobname="$p" "\def\preset{$p}\input{main.tex}" > "build/$p.stdout"; then
    mv -f "build/$p.pdf" "build/pdf/tomasz-sabala-$p.pdf"
    echo "→ build/pdf/$p.pdf"
  else
    tail -30 "build/$p.log"; exit 1
  fi
done
