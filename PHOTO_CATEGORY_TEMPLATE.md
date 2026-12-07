# Photography category template

Each category (Portfolio, Mini Sessions, Weddings...) is one file in `_photography/`, plus one folder of photos.

1. Create `_photography/weddings.md`
2. Create the folder `assets/images/photography/weddings/` (same name as the file) and drop photos in it.
3. That's it. Every image in the folder shows up automatically, sorted by filename. Name them `01-...jpg`, `02-...jpg` to control the order.

```yaml
---
title: Weddings
order: 3                      # position on the Photography page and the category buttons
summary: One line under the title.
thumbnail: cover.jpg          # optional; defaults to the first photo
meta:                         # optional facts (price, length, location...)
  - label: Price
    value: "$150"
cta:                          # optional button
  label: Book a session
  url: mailto:you@example.com   # or a booking page link
blocks: []                    # optional text/image/video blocks above the photos (same as projects)
gallery_title: Past sessions  # optional heading above the photos
image_dir: some-other-folder  # optional; only if the folder name differs from the file name
photos:                       # optional; use only if you want captions or alt text per photo
  - src: 01-first.jpg
    alt: Describe the photo
    caption: Optional
---
```

Notes:
- Without `photos:`, the gallery is built from the folder. With `photos:`, only the listed photos show.
- Use lowercase file extensions (`.jpg`, `.png`, `.webp`).
- Web-size your photos first (about 2000px on the long side). They are shown directly, with no automatic resizing.
- Anything written below the closing `---` shows as an intro paragraph.
- Wrap values containing a colon in quotes.
