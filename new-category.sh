#!/usr/bin/env bash
# Creates a new photography category and its photo folder.
# Usage: bash new-category.sh "Mini Sessions"
set -e
title="$1"
if [ -z "$title" ]; then echo 'Usage: bash new-category.sh "Category Name"'; exit 1; fi
slug=$(echo "$title" | tr '[:upper:]' '[:lower:]' | sed -E 's/[^a-z0-9]+/-/g; s/^-+|-+$//g')
file="_photography/$slug.md"
if [ -e "$file" ]; then echo "$file already exists"; exit 1; fi
mkdir -p _photography "assets/images/photography/$slug"
safe_title=${title//\"/\\\"}
count=$(ls _photography/*.md 2>/dev/null | wc -l | tr -d ' ')
cat > "$file" <<EOT
---
title: "$safe_title"
order: $((count + 1))      # position on the Photography page
summary: ""
# meta:
#   - label: Price
#     value: "\$150"
# cta:
#   label: Book a session
#   url: mailto:you@example.com
---
EOT
echo "Created $file"
echo "Put photos in assets/images/photography/$slug/ (they appear automatically)."
