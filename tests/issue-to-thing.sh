#!/usr/bin/env bash

set -euo pipefail

repo_root=$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)
fixture_dir="$repo_root/tests/fixtures/issue-to-thing"
test_dir=$(mktemp -d)
trap 'rm -rf "$test_dir"' EXIT

cp "$fixture_dir/things.yml" "$test_dir/things.yml"
export THINGS_FILE="$test_dir/things.yml"
export IMAGE_DIR="$test_dir/images"
export CATEGORIES='Running, Tech, Clothing, Hobbies, Books'

run() {
  ISSUE_TITLE=$1 ISSUE_BODY=$2 "$repo_root/scripts/issue-to-thing.sh"
}

out=$(run 'FlipBelt Half Tight' "$(cat "$fixture_dir/body.md")")
grep -qx 'slug=flipbelt-half-tight' <<< "$out"
grep -qx 'image_url=https://github.com/user-attachments/assets/1a2b3c4d-5e6f-7a8b-9c0d-112233445566' <<< "$out"
grep -qx "image_path=$IMAGE_DIR/flipbelt-half-tight.jpg" <<< "$out"

out=$(run 'Hario Switch: V60' 'Category: Tech')
grep -qx 'image_path=' <<< "$out"

diff -u <(sed "s#/assets/things/flipbelt#/$IMAGE_DIR/flipbelt#" "$fixture_dir/expected.yml") "$THINGS_FILE"

expect_error() {
  local out
  if out=$(run "$1" "$2"); then
    echo "expected failure for title '$1'" >&2
    exit 1
  fi
  grep -q "^error=.*$3" <<< "$out"
}

expect_error 'Some Shoe' 'Category: Shoes' 'is not one of'
expect_error 'garmin venu 4' 'Category: Running' 'already in Things'
expect_error ' ' 'Category: Running' 'title is empty'
diff -u <(sed "s#/assets/things/flipbelt#/$IMAGE_DIR/flipbelt#" "$fixture_dir/expected.yml") "$THINGS_FILE"

echo "issue-to-thing fixtures passed"
