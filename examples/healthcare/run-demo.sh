#!/bin/bash
# Healthcare Burner App — demo runner
#
# Regenerates the app from the Excel data, then opens the pieces in demo order.
# Fails loudly if something is missing. Do not add `2>/dev/null` to the `open`
# calls: this is the script that runs in front of a client, and a demo that
# prints success while opening nothing is worse than one that stops.

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
cd "$SCRIPT_DIR"

open_file() {
  local f="$1"
  if [[ ! -f "$f" ]]; then
    echo "   MISSING: $f" >&2
    return 1
  fi
  if command -v open >/dev/null 2>&1; then
    open "$f"
  elif command -v xdg-open >/dev/null 2>&1; then
    xdg-open "$f"
  else
    echo "   No opener found. Open manually: $SCRIPT_DIR/$f" >&2
    return 1
  fi
  echo "   Opened $f"
}

echo "Healthcare Burner App — demo"
echo "============================"
echo

echo "Step 0: Regenerating the app from the source data..."
python3 generator.py Healthcare_Sample_Data.xlsx healthcare_review.html
echo "   Built healthcare_review.html"
echo

echo "Step 1: Opening the demo script..."
open_file DEMO_SCRIPT.md
echo

echo "Step 2: Opening the source dataset..."
open_file Healthcare_Sample_Data.xlsx
echo

echo "Step 3: Opening the burner app..."
open_file healthcare_review.html
echo

echo "Demo ready. See DEMO_SCRIPT.md for talking points."
