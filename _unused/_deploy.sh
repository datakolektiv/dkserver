#!/usr/bin/env bash
# Deploy the built site to the production repo.
#
# Syncs the CONTENTS of _site/ into the production folder and deletes anything
# there that the build did not produce. Run this instead of copying by hand:
# copying the project folder (rather than _site/) is what published _unused/,
# the .Rmd sources and _site.yml to GitHub on 2026-08-27.
#
# Usage:  ./_deploy.sh          (from the project root)
#
# This script never runs git. Review `git status` afterwards, then commit yourself.

set -euo pipefail

SRC="/Users/goransm/Work/___DataKolektiv/DK_ServerLocal/_site"
DST="/Users/goransm/Work/___DataKolektiv/DK_ServerLocal_PRODUCTION/dkserver"

# --- safety checks -----------------------------------------------------------
[ -d "$SRC" ]            || { echo "ERROR: no _site/ — run rmarkdown::render_site() first"; exit 1; }
[ -f "$SRC/index.html" ] || { echo "ERROR: _site/index.html missing — build looks incomplete"; exit 1; }
[ -d "$DST/.git" ]       || { echo "ERROR: $DST is not a git repo — wrong target"; exit 1; }

pages=$(find "$SRC" -maxdepth 1 -name '*.html' | wc -l | tr -d ' ')
[ "$pages" -ge 5 ]       || { echo "ERROR: only $pages html files in _site — refusing to sync"; exit 1; }

# --- sync --------------------------------------------------------------------
# trailing slash on $SRC/ copies the CONTENTS, not the folder itself
rsync -a --delete \
  --exclude='.git' \
  --exclude='CNAME' \
  --exclude='README.md' \
  --exclude='.DS_Store' \
  "$SRC/" "$DST/"

echo "Synced $pages pages -> $DST"
echo
echo "Now review and commit yourself:"
echo "  cd $DST && git status --short"
