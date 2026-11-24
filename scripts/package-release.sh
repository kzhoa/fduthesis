#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."

scripts/sync-examples.sh
mkdir -p release
stage=$(mktemp -d "$PWD/release/stage.XXXXXX")
trap 'rm -r -- "$stage"' EXIT
mkdir -p "$stage/thesis/"{figures,cover}
cp LICENSE src/fduthesis.cls example/thesis/{README.md,main.tex,reference.bib} "$stage/thesis/"
cp example/thesis/cover/{cover-print.tex,fduthesis-logo.png} "$stage/thesis/cover/"
cp example/thesis/figures/{figure1,figure2}.pdf "$stage/thesis/figures/"

cp -R example/thesis/{chapters,fonts} "$stage/thesis/"

TEXINPUTS= scripts/run-tex.sh "$stage/thesis" /work -xelatex -halt-on-error -interaction=nonstopmode main.tex
TEXINPUTS= scripts/run-tex.sh "$stage/thesis" /work -xelatex -halt-on-error -interaction=nonstopmode -outdir=cover cover/cover-print.tex

cp "$stage/thesis/main.pdf" "$stage/thesis/thesis.pdf"
(cd "$stage" && zip -q fduthesis.zip thesis/fonts/ thesis/chapters/*.tex thesis/{fduthesis.cls,cover/fduthesis-logo.png,cover/cover-print.tex,main.tex,reference.bib,thesis.pdf,cover/cover-print.pdf,README.md,LICENSE,figures/figure1.pdf,figures/figure2.pdf})
cp "$stage/thesis/"{thesis.pdf,LICENSE} example/thesis/
cp "$stage/thesis/cover/cover-print.pdf" example/thesis/cover/
mv "$stage/fduthesis.zip" release/
