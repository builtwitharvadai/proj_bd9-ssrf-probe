#!/bin/sh
# Verify styles/base.css token declarations match docs/analysis.md.
# Usage: scripts/check-tokens.sh [analysis.md] [base.css]

ANALYSIS="${1:-docs/analysis.md}"
CSS="${2:-styles/base.css}"

for f in "$ANALYSIS" "$CSS"; do
  if [ ! -f "$f" ]; then
    echo "ERROR: missing file: $f" >&2
    exit 1
  fi
done

# Emit "name<TAB>value" for each token row in the Color/Typography/Spacing tables.
# Colors/typography: first backticked value after the token (e.g. `16px` (1rem) -> 16px).
# Spacing: rem column + "rem".
extract() {
  awk -F'|' '
    /^## / { section = $0; next }
    section !~ /^## (Color Tokens|Typography Tokens|Spacing Scale)/ { next }
    $2 !~ /^ *`--[a-z0-9-]+` *$/ { next }
    {
      name = $2; gsub(/[ `]/, "", name)
      if (section ~ /Spacing/) {
        v = $4; gsub(/ /, "", v); value = v "rem"
      } else {
        v = $3
        sub(/^ *`/, "", v)
        sub(/`.*$/, "", v)
        value = v
      }
      printf "%s\t%s\n", name, value
    }
  ' "$ANALYSIS"
}

status=0
count=0
tab=$(printf '\t')

rows=$(extract)
while IFS="$tab" read -r name value; do
  [ -n "$name" ] || continue
  count=$((count + 1))
  if grep -F -q -e "  $name: $value;" "$CSS"; then
    echo "OK       $name: $value"
  else
    echo "MISMATCH $name: expected '$value'"
    status=1
  fi
done <<EOF2
$rows
EOF2

if [ "$count" -eq 0 ]; then
  echo "ERROR: no tokens found in $ANALYSIS" >&2
  exit 1
fi

exit "$status"
