---
title: Anime Boston 2025
image_dir: ab-2025          # optional: images are looked up in assets/images/projects/my-project/
date: 2025-05-01               # newest date shows first on the projects page
thumbnail: 034A5209-Enhanced-NR.jpg        # grid image AND the image at the top of the page. Optional; the grid
                               # falls back to the first image in blocks
hero_image: 3I9A9745.jpg      # optional; use a different image at the top of this page only
hero_position: top             # optional; which part to keep when cropping: top, center, bottom, left, right
hero_alt: Describe the image   # optional alt text
hero: true                    # optional; no image at the top of the page
summary: One line shown under the thumbnail and at the top of the page.
meta:                          # optional small facts under the title
  - label: Year
    value: "2026"
  - label: Role
    value: Producer, Performer

blocks:                        # content, top to bottom. Mix and reorder freely.
  - type: text
    heading: Overview          # optional
    columns: 2                 # optional, 2 = two columns
    body: |
      Markdown text.

  - type: image
    src: photo.jpg
    alt: Describe the image
    caption: Optional
    width: wide                # wide (default) or narrow

  - type: image-text
    side: left                 # which side the image is on: left or right
    src: photo.jpg
    alt: Describe the image
    heading: Optional
    body: |
      Markdown text next to the image.

  - type: gallery
    columns: 3                 # 2, 3, 4...
    images:
      - src: a.jpg
        alt: Describe it
        caption: Optional
      - src: b.jpg
        alt: Describe it

  - type: video                # YouTube / Vimeo
    embed: https://www.youtube.com/embed/VIDEO_ID
    caption: Optional

  - type: video                # or a file in assets/videos/
    file: demo.mp4
    poster: poster.jpg         # optional preview image
---
