#!/bin/sh -e

File="$1"

[ -z "$File" ] && { echo "Error: no source file found"; exit 1; }

Output=$(grep '&Output:' "$File" | cut -d: -f2- | sed 's/^[[:space:]]*//' | tr -d '\n')

[ -z "$Output" ] && { echo "Error: &Output: not found in file"; exit 2; }

TmpDir=$(mktemp -d)
Path=$(dirname "$File")

cleanup() { rm -rf "$TmpDir"; }
trap cleanup EXIT HUP INT PIPE TERM

cp "$File" "$TmpDir/"
cd "$TmpDir"
g++ "$(basename "$File")" -o "$Output"

mv "$Output" "$Path/"

echo "Success: $Path/$Output"
