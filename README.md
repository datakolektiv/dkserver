# dkserver

DataKolektiv R Markdown website: https://datakolektiv.com/

Sources and the built site live in this one repo. GitHub Pages serves `docs/` from `main`.

## Update the site

RStudio: open `DK_server.Rproj`, edit, Build > Build Website, then commit and push from the Git tab.

Terminal, from this folder:

    Rscript -e 'rmarkdown::render_site()'
    git add -A && git commit -m "what changed"
    git push

## Folders

- `*.Rmd`, images, PDFs in the root: live. Everything here is published, linked or not.
- `docs/`: generated and wiped on every build. Never edit by hand.
- `_unused/`: retired pages and assets. In git (publicly visible), not on the site.
- `_private/`: ignored by git, only on this machine.
- `CNAME`: the custom domain; copied into `docs/` on every build. Do not delete.

A page whose name starts with `_` (e.g. `_draft.Rmd`) is not built.
