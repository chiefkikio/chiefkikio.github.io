# Project page template

Run `bash new-project.sh "My Project"` to create a starter file, or copy this into a new file in `_productions/` (for example `_productions/my-project.md`). The filename becomes the URL: `/productions/my-project/`.

```yaml
---
title: My Project
image_dir: my-project          # optional: images are looked up in assets/images/productions/my-project/
date: 2026-03-01               # newest date shows first on the Productions page
thumbnail: my-thumb.jpg        # optional; defaults to the first image in blocks
summary: One line shown under the thumbnail and at the top of the page.
meta:                          # optional small facts under the title
  - label: Year
    value: "2026"
  - label: Role
    value: Designer

blocks:                        # content, top to bottom. Mix and reorder freely.

  - type: text
    heading: Overview          # optional
    columns: 2                 # optional, 2 = two columns, balanced automatically
    body: |
      Markdown text.

  - type: text                 # two columns, and you choose where they break
    heading: Overview
    body: |
      Left column text.

      |||

      Right column text.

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
```

Notes:
- In a text block, put `|||` on its own line to start a new column there. You don't need `columns: 2` with it. On phones the columns stack.
- Image `src` values are looked up in `assets/images/productions/`, or in `assets/images/productions/<image_dir>/` if `image_dir` is set. A value starting with `/` is a site path, and `https://...` is used as-is.
- Anything you write below the closing `---` is shown as an intro paragraph at the top of the page.
