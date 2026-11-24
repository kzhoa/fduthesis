#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
engine=${1:-xelatex}
case "$engine" in
  xelatex|lualatex) ;;
  *) echo "usage: $0 [xelatex|lualatex] [tex-file]" >&2; exit 2 ;;
esac
file=${2:-example/thesis/main.tex}
out="build/compile/$engine/${file%.tex}"
workdir=$(dirname "$file")
input=$(basename "$file")
if [[ "$file" -ef example/thesis/cover/cover-print.tex ]]; then
  workdir=example/thesis
  input=cover/cover-print.tex
fi
mkdir -p "$out"
TEXINPUTS=/work/src: scripts/run-tex.sh "$PWD" "/work/$workdir" \
  "-$engine" -interaction=nonstopmode -halt-on-error "-outdir=/work/$out" "$input"

if [[ "$file" -ef example/thesis/cover/cover-print.tex ]]; then
  cp "$out/cover-print.pdf" example/thesis/cover/cover-print.pdf
fi
