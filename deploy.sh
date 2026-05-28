#!/usr/bin/env bash
# Build (best-effort), stage, and deploy the resume site to Cloudflare Pages.
#   root (anton.vakulchyk.com)  -> standalone (clean) resume   [index.html]
#   /code.html                  -> terminal resume             [code.html]
#
# Usage:  ./deploy.sh
# Requires: wrangler (logged in via `wrangler login`). A Chromium browser is
# only needed to refresh the PDFs; if it's missing the deploy still ships the
# existing PDFs.
set -uo pipefail
cd "$(dirname "$0")"

echo "==> Refreshing PDFs (best-effort)..."
./build.sh || echo "   (PDF build skipped/failed — shipping existing PDFs)"

echo "==> Staging site/ (clean) ..."
rm -rf site && mkdir site
cp anton-vakulchyk-resume-standalone.html site/index.html   # root = clean resume
cp anton-vakulchyk-resume-terminal.html   site/code.html    # /code.html = terminal
cp anton-vakulchyk-resume-standalone.pdf  site/
cp anton-vakulchyk-resume-terminal.pdf    site/
cp og.png favicon.svg apple-touch-icon.png site/   # social card + favicons

echo "==> Deploying to Cloudflare Pages (project: anton-resume)..."
wrangler pages deploy site --project-name=anton-resume --branch=main

echo "==> Done."
echo "    root       -> standalone : https://anton.vakulchyk.com"
echo "    /code.html -> terminal   : https://anton.vakulchyk.com/code.html"
