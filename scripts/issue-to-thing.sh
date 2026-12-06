#!/usr/bin/env bash

set -euo pipefail

: "${ISSUE_TITLE:?ISSUE_TITLE is required}"
: "${ISSUE_BODY:?ISSUE_BODY is required}"
: "${THINGS_FILE:?THINGS_FILE is required}"
: "${CATEGORIES:?CATEGORIES is required}"
IMAGE_DIR=${IMAGE_DIR:-assets/things}

fail() {
  printf 'error=%s\n' "$1"
  exit 1
}

field() {
  printf '%s\n' "$ISSUE_BODY" | tr -d '\r' | grep -i -m1 "^$1:" | sed "s/^[^:]*:[[:space:]]*//; s/[[:space:]]*$//" || true
}

yaml_value() {
  local value=$1
  if [[ $value =~ ^[A-Za-z0-9] && $value != *': '* && $value != *' #'* && $value != *'"'* ]]; then
    printf '%s' "$value"
  else
    value=${value//\\/\\\\}
    printf '"%s"' "${value//\"/\\\"}"
  fi
}

name=$(printf '%s' "$ISSUE_TITLE" | tr -d '\r' | sed 's/^[[:space:]]*//; s/[[:space:]]*$//')
category=$(field Category)
url=$(field URL)
fill=$(field Fill | tr '[:upper:]' '[:lower:]')
image_url=$(printf '%s\n' "$ISSUE_BODY" | grep -o -m1 'https://github.com/user-attachments/assets/[A-Za-z0-9-]*' || true)

[[ -n $name ]] || fail "The issue title is empty. Use the thing's name as the title."

match=""
IFS=',' read -ra allowed <<< "$CATEGORIES"
for c in "${allowed[@]}"; do
  c=$(printf '%s' "$c" | xargs)
  if [[ $(printf '%s' "$c" | tr '[:upper:]' '[:lower:]') == "$(printf '%s' "$category" | tr '[:upper:]' '[:lower:]')" ]]; then match=$c; fi
done
[[ -n $match ]] || fail "Category '${category}' is not one of: ${CATEGORIES}."

slug=$(printf '%s' "$name" | tr '[:upper:]' '[:lower:]' | sed 's/[^a-z0-9]\{1,\}/-/g; s/^-//; s/-$//')
[[ -n $slug ]] || fail "Could not make a file name from the title '${name}'."
if grep -q -i -x -F -- "- name: $(yaml_value "$name")" "$THINGS_FILE"; then
  fail "'${name}' is already in Things."
fi

entry="- name: $(yaml_value "$name")"$'\n'"  category: ${match}"
[[ -n $url ]] && entry+=$'\n'"  url: $(yaml_value "$url")"
if [[ -n $image_url ]]; then
  [[ ! -e "$IMAGE_DIR/$slug.jpg" ]] || fail "The image $IMAGE_DIR/$slug.jpg already exists."
  entry+=$'\n'"  image: /$IMAGE_DIR/$slug.jpg"
fi
[[ $fill == yes || $fill == true ]] && entry+=$'\n'"  fill: true"

ENTRY="$entry" CATEGORY="$match" awk '
  BEGIN { RS = ""; ORS = "\n\n" }
  { block[NR] = $0; if ($0 ~ "\n  category: " ENVIRON["CATEGORY"] "(\n|$)") last = NR }
  END {
    for (i = 1; i <= NR; i++) {
      printf "%s%s", block[i], (i < NR || last == NR) ? ORS : "\n"
      if (i == last) printf "%s%s", ENVIRON["ENTRY"], (i < NR) ? ORS : "\n"
    }
    if (!last) printf "\n%s\n", ENVIRON["ENTRY"]
  }
' "$THINGS_FILE" > "$THINGS_FILE.tmp"
mv "$THINGS_FILE.tmp" "$THINGS_FILE"

printf 'slug=%s\n' "$slug"
printf 'image_url=%s\n' "$image_url"
printf 'image_path=%s\n' "${image_url:+$IMAGE_DIR/$slug.jpg}"
