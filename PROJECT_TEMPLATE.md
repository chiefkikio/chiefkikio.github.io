# Project page template

Run `bash new-project.sh "My Project"` (or `... "Act Name" performance` for the Performance section) to create a starter file, or copy this into a new file in `_projects/` (for example `_projects/my-project.md`). The filename becomes the URL: `/projects/my-project/`.

```yaml
---
title: My Project
image_dir: my-project          # optional: images are looked up in assets/images/projects/my-project/
date: 2026-03-01               # newest date shows first on the projects page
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
```

Notes:
- Image `src` values are looked up in `assets/images/projects/`, or in `assets/images/projects/<image_dir>/` if `image_dir` is set. A value starting with `/` is a site path, and `https://...` is used as-is.
- Anything you write below the closing `---` is shown as an intro paragraph at the top of the page.
