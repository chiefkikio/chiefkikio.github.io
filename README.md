# Portfolio

A minimal Jekyll portfolio: sticky top bar, Home / Productions / Circus / About pages, individual project pages with flexible layouts, and a light/dark toggle.

## Run locally

    bundle install
    bundle exec jekyll serve

Then open http://localhost:4000.

## Customize

| What | Where |
| --- | --- |
| Name, site title | `_config.yml` |
| Logos in the top bar | `_data/socials.yml` |
| "Work with me" email | `_data/contact.yml` |
| Nav links | `_data/nav.yml` |
| Home / About pages | `index.html`, `about.html` |
| Productions (projects) | one file per project in `_productions/` (see `PROJECT_TEMPLATE.md`) |
| Project page layout/CSS | `_layouts/project.html`, `_includes/blocks.html`, `assets/css/main.css` |
| Fonts | `<link>` in `_layouts/default.html` + `--font-head` / `--font-body` in `assets/css/main.css` (Bungee + Archivo) |
| Colors, sizing | CSS variables at the top of `assets/css/main.css` |
| Circus page | `circus.html` (text, gallery and video are in the `blocks:` list), images in `assets/images/circus/` |
| Photography categories (hidden for now, see `_data/nav.yml`) | one file per category in `_photography/` plus a photo folder in `assets/images/photography/<same-name>/` (see `PHOTO_CATEGORY_TEMPLATE.md`) |
| Your own CSS tweaks | `assets/css/custom.css` (loads after main.css and overrides it) |

## Adding a project

1. Run `bash new-project.sh "My Project Title"`. This creates `_productions/my-project-title.md` (with today's date) and an image folder `assets/images/productions/my-project-title/`.
2. Put that project's images in its folder (videos in `assets/videos/`).
3. Edit the project file: add a summary and fill in the `blocks:` list (see `PROJECT_TEMPLATE.md`).

Projects are sorted by `date`, newest first, on the Productions page (change direction under `newest_first` in `_config.yml`). Prev/next links follow the same order. If you leave out `thumbnail`, the first image in the page is used.

## Deploy on GitHub Pages

Push to a repo named `yourname.github.io` (or set `baseurl` in `_config.yml` for a project repo) and enable Pages.
