#!/bin/bash

set -euo pipefail

cd "$(dirname "$0")/.."

echo "===== OPSPULSE | AUTOMATED TESTING ====="

echo "[1/7] Checking HTML"
test -s app/index.html

echo "[2/7] Checking CSS"
test -s app/css/style.css

echo "[3/7] Checking JavaScript"
test -s app/js/script.js

echo "[4/7] Checking application title"
grep -q "OpsPulse 360" app/index.html

echo "[5/7] Checking CSS integration"
grep -q "css/style.css" app/index.html

echo "[6/7] Checking JavaScript integration"
grep -q "js/script.js" app/index.html

echo "[7/7] Validating Docker Compose"
docker compose config -q

echo "===== ALL 7 TESTS PASSED ====="
