#!/usr/bin/env bash
# Commit bodies stay short so history reads by subject; longer detail belongs
# in the spec (~/notes) or the PR description. LEFTHOOK=0 skips this on purpose.
set -euo pipefail

message_file="$1"
max_lines=8
max_width=72

# Drop everything git adds below the scissors line (commit --verbose) and its comments.
message=$(sed -e '/^# -* >8 -*$/,$d' -e '/^#/d' "$message_file")

subject=$(printf '%s\n' "$message" | head -n 1)
if [[ "$subject" == Merge* ]]; then
  exit 0
fi

body=$(printf '%s\n' "$message" | tail -n +2 | grep -v '^[[:space:]]*$' || true)
line_count=$(printf '%s' "$body" | grep -c '' || true)
long_lines=$(printf '%s\n' "$body" | grep -v 'https\?://' | awk -v max="$max_width" 'length($0) > max' || true)

if [[ "$line_count" -gt "$max_lines" ]]; then
  echo "Commit body is $line_count lines; the limit is $max_lines. Say what changed and why, and put detail in the spec or PR."
  exit 1
fi

if [[ -n "$long_lines" ]]; then
  echo "Commit body lines must be $max_width characters or fewer. Wrap these:"
  printf '%s\n' "$long_lines"
  exit 1
fi
