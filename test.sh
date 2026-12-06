#!/usr/bin/env bash
# Tests for the alarm-clock one-liner entry.
# Checks: single line, 1-199 char gate, deterministic main.ts output,
# entry.txt matches line.txt exactly, no personal information in entry files.
set -euo pipefail
cd "$(dirname "$0")"

fail() { echo "FAIL: $*" >&2; exit 1; }

# 1. line.txt exists, is a single line, 1-199 characters, no trailing newline.
[ -f line.txt ] || fail "line.txt missing"
LINES=$(wc -l < line.txt)
[ "$LINES" -eq 0 ] || fail "line.txt has $LINES newline(s); must be a single line with no trailing newline"
CHARS=$(wc -m < line.txt)
echo "line.txt: $CHARS characters"
[ "$CHARS" -ge 1 ] || fail "line.txt is empty"
[ "$CHARS" -le 199 ] || fail "line.txt is $CHARS chars, over the 199 limit"
# Not only whitespace.
grep -q '[^[:space:]]' line.txt || fail "line.txt is only whitespace"

# 2. main.ts runs twice, byte-identical output.
TMP1=$(mktemp -d); TMP2=$(mktemp -d)
trap 'rm -rf "$TMP1" "$TMP2"' EXIT
# main.ts is TypeScript; strip types for the check run if available, else use node --experimental-strip-types.
if node --experimental-strip-types --version >/dev/null 2>&1; then
  RUNNER="node --experimental-strip-types"
else
  RUNNER="npx -y tsx"
fi
MAKEFUN_OUTPUT_DIR="$TMP1" $RUNNER main.ts
MAKEFUN_OUTPUT_DIR="$TMP2" $RUNNER main.ts
cmp -s "$TMP1/entry.txt" "$TMP2/entry.txt" || fail "two runs of main.ts differ"

# 3. entry.txt matches line.txt exactly.
cmp -s "$TMP1/entry.txt" line.txt || fail "entry.txt does not match line.txt byte for byte"
ENTRY_CHARS=$(wc -m < "$TMP1/entry.txt")
[ "$ENTRY_CHARS" -eq "$CHARS" ] || fail "entry.txt char count ($ENTRY_CHARS) != line.txt ($CHARS)"

# 4. No personal information in the entry files.
# Generic patterns only: email addresses, seed/private-key material.
# (test.sh itself is excluded: it names the patterns it checks for.)
for f in line.txt main.ts BRIEF.md README.md LICENSE; do
  grep -qE '[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}' "$f" && fail "$f contains an email address"
  grep -qiE 'seed phrase|private key|password|passport' "$f" && fail "$f contains sensitive wording"
done

echo "All checks passed: single line, $CHARS chars (limit 199), deterministic, entry.txt == line.txt, no personal info."
