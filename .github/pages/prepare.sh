#!/usr/bin/env bash
# Copies course/ into a folder that Jekyll can build. The lessons themselves are not changed.
# Usage: prepare.sh <output folder> <owner/repo>
set -euo pipefail

out=$1
blob="https://github.com/$2/blob/main"

if [ -e "$out" ]; then
  echo "$out already exists" >&2
  exit 1
fi
mkdir -p "$out"
cp -R .github/pages/_config.yml .github/pages/_layouts "$out/"

# Adds the page title, and "raw" so Jekyll leaves {{ }} in code and diagrams alone.
# Reads the page from stdin. $1 is its path in the repo, $2 is where to write it.
write_page() {
  local title
  title=$(grep -m1 '^# ' "$1" | tr -d '\r' | sed -E 's/^# +//; s/\\/\\\\/g; s/"/\\"/g')
  mkdir -p "$(dirname "$2")"
  {
    printf -- '---\nlayout: default\ntitle: "%s"\nsource_url: "%s/%s"\n---\n{%% raw %%}\n' "$title" "$blob" "$1"
    cat
    printf '\n{%% endraw %%}\n'
  } > "$2"
}

# README.md becomes index.md, so each lesson gets a clean address.
# Links to files outside course/ go to GitHub.
while IFS= read -r -d '' file; do
  page=${file#course/}
  sed -E \
    -e "s#\]\((\.\./)+(START-HERE\.md|templates/)#](${blob}/\2#g" \
    -e 's#\]\(([^):]*/)README\.md#](\1#g' \
    -e 's#\]\(README\.md#](./#g' \
    "$file" | write_page "$file" "$out/${page%README.md}index.md"
done < <(find course -name README.md -print0)

# The repo README is the home page. The line that points to the website is not needed there.
sed -E \
  -e "/^\*\*Prefer a website/,+1d" \
  -e 's#\]\(course/([^)]*)README\.md#](\1#g' \
  -e "s#\]\(([A-Z][A-Za-z_-]*(\.md)?)\)#](${blob}/\1)#g" \
  README.md | write_page README.md "$out/index.md"

# Stops the build if a page links to something that is not on the site.
broken=0
while IFS= read -r match; do
  page=${match%%:*}
  link=${match#*:](}
  link=${link%)}
  link=${link%%#*}
  if [ -n "$link" ] && [ ! -f "${page%/*}/${link%/}/index.md" ]; then
    echo "Broken link in $page: $link" >&2
    broken=1
  fi
done < <(grep -roE --include=index.md '\]\([^):]+\)' "$out")
exit "$broken"
