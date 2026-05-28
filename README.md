# Anton Vakulchyk — Resume

Source, PDFs, and deploy tooling for my personal resume site.

**Live:**
- Clean version — https://anton.vakulchyk.com
- Terminal version — https://anton.vakulchyk.com/code.html

Hosted on Cloudflare Pages (project `anton-resume`).

## Versions

| File | Output | Use |
|------|--------|-----|
| `anton-vakulchyk-resume.html` | — | Editable master (clean design; logos referenced as files) |
| `anton-vakulchyk-resume-standalone.html` | `index.html` | Clean resume, self-contained (logos embedded as base64) |
| `anton-vakulchyk-resume-terminal.html` | `code.html` | Terminal / CLI-styled resume, self-contained |
| `anton-vakulchyk-resume-ATS.txt` | — | Plain-text version for ATS / application portals |
| `*.pdf` | — | Print-ready PDFs of the clean and terminal versions |

The two HTML resumes cross-link to each other, each has a PDF download button, and
both share a social preview card (`og.png`) and favicon.

## Project layout

```
*.html / *.txt          resume sources (see table above)
*.pdf                   generated PDFs
*_logo.jpeg             company logos used in the experience section
og.png / og-card.html   social share preview card (+ its render source)
favicon.svg
apple-touch-icon.png / icon.html   favicons (+ render source)
build.sh                render HTML -> PDF (headless Chrome)
deploy.sh               build + stage site/ + deploy to Cloudflare Pages
site/                   exactly what gets published (build output)
```

## Build & deploy

Requires [`wrangler`](https://developers.cloudflare.com/workers/wrangler/) (logged in
via `wrangler login`) and a Chromium-based browser for PDF rendering.

```sh
# Regenerate PDFs from the HTML
./build.sh                       # both resumes
./build.sh some-resume.html      # just one -> some-resume.pdf

# Build, stage, and publish to Cloudflare Pages
./deploy.sh
```

`deploy.sh` publishes the clean resume at `/` and the terminal resume at `/code.html`.

## Notes

- **PDF rendering** uses Chrome headless `--print-to-pdf`. For the dark terminal PDF,
  full-bleed backgrounds require `@page { margin: 0 }` plus `print-color-adjust: exact`
  (the page margin box is otherwise rendered as white paper — the root background does
  not fill it).
- **Fast redeploy:** if only HTML/content changed (not the PDFs), skip the build and
  publish the already-staged folder directly: `wrangler pages deploy site --project-name=anton-resume`.
- `.wrangler/` (local cache) is gitignored.
