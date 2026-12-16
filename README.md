# gig-lang.org

Static website and language documentation for the [Gig programming language](https://github.com/UBIDECO/gig), published at [gig-lang.org](https://gig-lang.org).

The site is pure HTML5, CSS3, and standalone SVG graphics—no build step, static site generator, JavaScript, CSS animations, cookies, trackers, or external runtime requests.

## Repository Structure

```text
.
├── index.html                    # Overview, language features, 4-paradigm synthesis & goals
├── gig-vs-zig.html               # Gig vs. Zig comparison, compiler pipeline & roadmap
├── zig-to-gig.html               # Implementing standard Zig patterns in Gig (cycles, structs, I/O, FFI)
├── gig-keywords.html             # Complete reference for the 12 new Gig keywords & C11 lowering
├── zig-keywords.html             # Reference for the 40 retained and 6 removed Zig keywords
├── stdlib.html                   # Pure-Gig standard library architecture & module port status
├── status.html                   # Language implementation status: what is done & what is pending
├── support.html                  # Sponsors (Pandora Prime Inc.), institutional backing & donations
├── style.css                     # Pure CSS3 emerald-green & charcoal layout (topbar, split hero, sticky-sidebar docs)
├── logo.svg                      # Vector Gig emblem: green musical F-clef (no dots)
├── favicon.ico                   # Multi-size browser favicon (16x16, 32x32, 48x48)
├── favicon-32x32.png             # 32x32 raster PNG favicon
├── apple-touch-icon.png          # 180x180 iOS/Safari touch icon
├── icon-192.png                  # 192x192 web app manifest icon
├── icon-512.png                  # 512x512 web app manifest icon
├── site.webmanifest              # Web App Manifest (name, theme color, icons)
├── og/                           # 1200x630 Open Graph & Twitter/X social preview PNGs (one per page)
│   ├── index.png
│   ├── zig-to-gig.png
│   ├── gig-keywords.png
│   ├── zig-keywords.png
│   ├── gig-vs-zig.png
│   ├── stdlib.png
│   ├── status.png
│   └── support.png
├── diagrams/
│   ├── gig-synthesis.svg             # Four-paradigm synthesis infographic (desktop)
│   ├── gig-synthesis-mobile.svg      # Four-paradigm synthesis infographic (mobile)
│   ├── compiler-pipeline.svg         # Five-stage compiler & AIR pipeline (desktop)
│   ├── compiler-pipeline-mobile.svg  # Five-stage compiler & AIR pipeline (mobile)
│   ├── safety-model.svg              # Compile-time ownership & concurrency lifecycle (desktop)
│   ├── safety-model-mobile.svg       # Compile-time ownership & concurrency lifecycle (mobile)
│   ├── roadmap.svg                   # Readiness chart and compiler roadmap (desktop)
│   ├── roadmap-mobile.svg            # Readiness chart and compiler roadmap (mobile)
│   └── pandora-prime-logo.svg        # Sponsor logo for Pandora Prime Inc.
├── CNAME                         # Custom domain declaration (gig-lang.org) for GitHub Pages
├── .nojekyll                     # Disables Jekyll processing on GitHub Pages
└── .github/workflows/
    └── deploy.yml                # GitHub Actions workflow for GitHub Pages deployment
```

## Running Locally

No compilation, bundler, or package installation is required. All stylesheet and SVG paths are relative, so the site can be previewed either by opening `index.html` directly or by serving the directory over HTTP:

```sh
python3 -m http.server 8000 --bind 127.0.0.1
```

Then open <http://127.0.0.1:8000> in any browser.

## Hosting on GitHub Pages (`gig-lang.org`)

This repository is pre-configured for GitHub Pages with the custom apex domain `gig-lang.org`:

- `CNAME` declares `gig-lang.org` as the custom domain.
- `.nojekyll` bypasses Jekyll so GitHub Pages serves static HTML, CSS, and SVG files verbatim.
- `.github/workflows/deploy.yml` stages only the public site assets (`*.html`, `style.css`, `logo.svg`, favicons, app icons, `site.webmanifest`, `diagrams/`, `og/`, `CNAME`, `.nojekyll`) and deploys them to GitHub Pages on pushes to `master` or `main`.

### DNS Configuration

At the DNS provider for `gig-lang.org`, configure the apex (`@`) records pointing to GitHub Pages and an optional `www` redirect record:

| Host / Name | Type | Value |
| --- | --- | --- |
| `@` | `A` | `185.199.108.153` |
| `@` | `A` | `185.199.109.153` |
| `@` | `A` | `185.199.110.153` |
| `@` | `A` | `185.199.111.153` |
| `@` | `AAAA` | `2606:50c0:8000::153` |
| `@` | `AAAA` | `2606:50c0:8001::153` |
| `@` | `AAAA` | `2606:50c0:8002::153` |
| `@` | `AAAA` | `2606:50c0:8003::153` |
| `www` | `CNAME` | `ubideco.github.io.` |

### Enabling GitHub Pages in Repository Settings

1. Push this repository to GitHub (for example, `github.com/UBIDECO/gig-lang.org` on `master` or `main`).
2. Open **Settings → Pages** in the GitHub repository:
   - **Via GitHub Actions (recommended):** Under **Build and deployment → Source**, select **GitHub Actions**. Trigger `.github/workflows/deploy.yml` by pushing to `master`/`main` or running it manually from the **Actions** tab.
   - **Via Branch Deployment (alternative):** Under **Build and deployment → Source**, select **Deploy from a branch**, choose `master` (or `main`) and `/ (root)`, and save.
3. Under **Custom domain**, enter `gig-lang.org` and click **Save**.
4. Once GitHub verifies DNS and provisions the TLS certificate, enable **Enforce HTTPS**.

## Author, Copyright & License

Created by **Dr Maxim Orlovsky**.

© 2026 [UBIDECO Labs](https://ubideco.org), Institute for Distributed and Cognitive Systems, Switzerland.

Distributed under the MIT License, matching the [Gig repository](https://github.com/UBIDECO/gig).
