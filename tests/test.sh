#!/bin/bash
set -e
echo "Running tests..."

[ -f index.html ] || { echo "FAIL: index.html missing"; exit 1; }
grep -q "<h1>" index.html || { echo "FAIL: no heading found"; exit 1; }
[ -f style.css ] || { echo "FAIL: style.css missing"; exit 1; }

echo "All tests passed."