#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
PUZZLEGEN_DIR="${PUZZLEGEN_DIR:-$(dirname "$ROOT_DIR")/puzzlegen}"

if [[ -d "$PUZZLEGEN_DIR/.git" ]]; then
  printf 'Using existing puzzlegen checkout at %s\n' "$PUZZLEGEN_DIR"
else
  git clone https://github.com/martius-lab/puzzlegen.git "$PUZZLEGEN_DIR"
fi

python -m pip install --no-deps -e "$PUZZLEGEN_DIR"

mkdir -p \
  "$ROOT_DIR/data/ice_slider/train" \
  "$ROOT_DIR/data/ice_slider/test" \
  "$ROOT_DIR/data/digit_jump/train" \
  "$ROOT_DIR/data/digit_jump/test" \
  "$ROOT_DIR/results"

printf 'Bootstrap complete. Generate datasets and run training from %s\n' "$ROOT_DIR"
