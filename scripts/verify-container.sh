#!/bin/sh
set -eu
blood --version
clang --version | head -1
blood check
blood test
blood lint
blood build
# Compare bytes, including exactly one terminal LF. Command substitution would strip LF.
actual=$(mktemp)
expected=$(mktemp)
trap 'rm -f "$actual" "$expected"' EXIT
blood run > "$actual"
printf '%s\n' 'blood-api-starter: learning mode' > "$expected"
cat "$actual"
cmp "$expected" "$actual"
