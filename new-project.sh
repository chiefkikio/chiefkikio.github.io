#!/usr/bin/env bash
# Creates a new project or performance page from a starter template.
# Usage: bash new-project.sh "Title" [projects|performance]   (default: projects)
set -e

title="$1"
section="${2:-projects}"
if [ -z "$title" ]; then
  echo 'Usage: bash new-project.sh "Title" [projects|performance]'
  exit 1
fi
if [ ! -d "_$section" ]; then
  echo "No _$section folder. Section must be one of: projects, performance"
  exit 1
fi

slug=$(echo "$title" | tr '[:upper:]' '[:lower:]' | sed -E 's/[^a-z0-9]+/-/g; s/^-+|-+$//g')
file="_$section/$slug.md"
if [ -e "$file" ]; then
  echo "$file already exists"
  exit 1
fi

safe_title=${title//\"/\\\"}
today=$(date +%Y-%m-%d)
mkdir -p "assets/images/$section/$slug"

cat > "$file" <<EOT
---
title: "$safe_title"
date: $today          # newest date shows first. Change it to when this happened.
image_dir: $slug      # images live in assets/images/$section/$slug/
summary: ""           # optional one-liner (wrap in quotes if it contains a colon)
# thumbnail: cover.jpg  # optional. Leave out to use the first image below.
# meta:
#   - label: Year
#     value: "$(date +%Y)"

blocks:
  - type: text
    heading: Overview
    body: |
      Write about it here.

  # Add more blocks below. Copy from PROJECT_TEMPLATE.md. For example:
  # - type: image
  #   src: photo-1.jpg        # file in assets/images/$section/$slug/
  #   alt: Describe the image
  # - type: video
  #   embed: https://www.youtube.com/embed/VIDEO_ID
---
EOT

echo "Created $file"
echo "Created assets/images/$section/$slug/ for its images."
echo "Next: add images there, then edit the file."
