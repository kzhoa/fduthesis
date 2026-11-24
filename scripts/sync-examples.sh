#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
for example in example/thesis example/thesis_en; do
  mkdir -p "$example/cover"
  cp src/fduthesis.cls "$example/"
  cp src/fduthesis-logo.png "$example/cover/"
done
