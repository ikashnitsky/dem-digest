# Demographic Digest

**Demographic Digest** (*Демографический Дайджест*) is a regular column in [Demoscope Weekly](http://demoscope.ru) publishing concise Russian-language reviews of notable demographic studies from leading international journals. Selected reviews are also reprinted in [Demographic Review](https://demreview.hse.ru).

Live website: **[ikashnitsky.phd/dem-digest](https://ikashnitsky.phd/dem-digest/)**

Built with [Quarto](https://quarto.org) and deployed automatically to GitHub Pages.

## Repository Structure

```text
.
├── _quarto.yml                 # Quarto website configuration, navbar, footer, theme
├── _brand.yml                  # Brand palette, logo, and Alegreya typography
├── index.qmd                   # Homepage (banner + 4-column card grid + RSS feed)
├── archive/index.qmd           # Chronological list of article reviews (archive)
├── bonus/index.qmd             # Chronological list of bonus notes (bonus)
├── about-ru.qmd                # Project description in Russian
├── about-en.qmd                # Project description in English
├── posts/
│   ├── _metadata.yml           # Shared post settings and Lua filter hook
│   └── YYYY-MM-DD-slug/
│       └── index.qmd           # Individual post source (170 posts)
├── _drafts/
│   ├── 000000-template.qmd     # Starter template for new posts
│   └── *.md                    # Unpublished drafts (ignored during render)
├── assets/
│   ├── styles.scss             # Custom editorial theme rules layered over _brand.yml
│   ├── authors.json            # Author metadata (name, website, bio, avatar filename)
│   ├── post-chrome.lua         # Adds post breadcrumbs and bottom author bio card
│   ├── post-list.ejs           # Listing template for Archive and Bonus pages
│   └── icons/                  # Favicons and touch icons
├── images/
│   ├── site/                   # Banner, logo, and fallback teaser
│   ├── authors/                # 80x80 author avatars
│   ├── teasers/                # 16:10 homepage card thumbnails
│   └── 2015/ ... 2023/         # In-article figures grouped by publication year
├── misc/                       # Downloadable attachments (PDFs)
└── .github/workflows/
    └── publish.yml             # GitHub Actions build & GitHub Pages deployment
```

## Local Development

Install [Quarto CLI](https://quarto.org/docs/get-started/) (v1.8+ recommended for `_brand.yml` support), then run:

```bash
# Preview locally with live reload
quarto preview

# Render the full static site into _site/
quarto render
```

## Adding a New Post

1. Create a folder `posts/YYYY-MM-DD-slug/index.qmd` (you can copy [`_drafts/000000-template.qmd`](_drafts/000000-template.qmd)).
2. Place a 16:10 card thumbnail (400×250 px) in `images/teasers/` and any article figures in `images/YYYY/`.
3. Fill in the YAML front matter:

```yaml
---
title: "Article Title"
date: "2026-01-01"
author: "Илья Кашницкий"
author-id: ik0x
categories:
  - archive          # or: bonus
image: /images/teasers/260101-author.png
description: "Short plain-text excerpt shown on the homepage card (~160 chars)."
---
```

- `author-id` looks up the author's bio, link, and avatar in [`assets/authors.json`](assets/authors.json) to render the bottom author card automatically (defaults to `ilya` if omitted).
- To add a new contributor, add an entry to [`assets/authors.json`](assets/authors.json) and place their avatar in `images/authors/`.
- Legacy Jekyll URLs (`/{archive,bonus}/YYYY/MM/DD/slug/`) are preserved via Quarto `aliases` in migrated posts.

## Deployment

Pushes to `master` (or `main`) trigger [`.github/workflows/publish.yml`](.github/workflows/publish.yml), which renders the site with Quarto and deploys `_site/` to GitHub Pages.

> **GitHub Pages setting:** Make sure **Settings → Pages → Build and deployment → Source** is set to **GitHub Actions** so GitHub's legacy Jekyll builder does not run alongside the Quarto workflow.

## License

MIT License — see [`LICENSE`](LICENSE). Contact: [ilya.kashnitsky@gmail.com](mailto:ilya.kashnitsky@gmail.com).
