<div align="center">

<a href="https://datakolektiv.com/">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset=".github/DK_Logo_Graph_dark.png">
    <img src=".github/DK_Logo_Graph_light.png" alt="DataKolektiv" width="240">
  </picture>
</a>

### AI, Decisions, and Data

This is the repository behind **[datakolektiv.com](https://datakolektiv.com/)**

[🌐 Website](https://datakolektiv.com/) &nbsp;·&nbsp; [👤 About](https://datakolektiv.com/about.html) &nbsp;·&nbsp; [🎤 Media](https://datakolektiv.com/media.html) &nbsp;·&nbsp; [💼 LinkedIn](https://www.linkedin.com/in/gmilovanovic/) &nbsp;·&nbsp; [✉️ Contact](https://datakolektiv.com/contact.html)

</div>

---

## 👋 Who we are

**DataKolektiv** is a boutique AI, Decisions, and Data consultancy based in Belgrade, Serbia, founded in 2017 by [Dr Goran S. Milovanović](https://datakolektiv.com/about.html).

We help organizations make better decisions with AI, data science, and machine learning, from strategy through production. We come to AI from computational cognitive science, so we start with how decisions actually get made, not just how models get trained.

## 🚀 What we do

### 🧭 AI Transformation Consulting

| | Format | What you get |
|---|---|---|
| 🏃&nbsp;**[AI&nbsp;Marathon](https://datakolektiv.com/AI_Marathon.html)** | Several months to a year, in six tiers | The full transformation programme, from discovery to governance and cultural change |
| ⚡&nbsp;**[AI&nbsp;Sprint](https://datakolektiv.com/AI_Sprint.html)** | Four 90-minute sessions | A discovery report and a strategic implementation roadmap |
| 🛠️&nbsp;**[AI&nbsp;Hackathon](https://datakolektiv.com/AI_Hackathon.html)** | One intensive day | AI applied to one specific business challenge of yours |

### 🎓 Education

| | For whom | What it is |
|---|---|---|
| 📊 **[AI Analyst LAB](https://datakolektiv.com/AIAnalystLAB.html)** | Professionals, including absolute beginners | Data analysis with AI and vibe coding in Python |
| 🧠 **[Decision Intelligence LAB](https://datakolektiv.com/DecisionIntelligence.html)** | Decision makers, no coding needed | Making use and sense of AI in business decisions *(coming soon)* |
| 🤝 **Mentorship Programme** ([English](https://datakolektiv.com/Mentorship.html) · [Srpski](https://datakolektiv.com/Mentorship_SR.html)) | Future data analysts | Thirteen weeks from spreadsheets to a first serious job in Data Analytics |

📬 **Want to work with us?** [Get in touch](https://datakolektiv.com/contact.html) or write to [hello@datakolektiv.com](mailto:hello@datakolektiv.com).

---

## 🔧 Working on this website

The site is built with [R Markdown](https://rmarkdown.rstudio.com/). The sources and the built site live together in this repo, and GitHub Pages serves the `docs/` folder from `main`.

> [!IMPORTANT]
> Pushing to `main` updates the live site in about a minute. This repo is public, so never commit anything private.

### 💻 First-time setup

You need Git, R (ideally 4.4) and RStudio.

```bash
git clone https://github.com/datakolektiv/dkserver.git
```

Open `DK_server.Rproj` in RStudio and install the packages from the R console:

```r
renv::restore()
```

### ✏️ Updating the site

**In RStudio:** pull, edit the `.Rmd` files, click **Build Website**, then commit and push from the Git tab.

**In Terminal**, from this folder:

```bash
git pull
# edit the .Rmd files, then:
Rscript -e 'rmarkdown::render_site()'
git add -A && git commit -m "what changed"
git push
```

Always build before you commit: the live site only changes when `docs/` does.

### 📁 What is where

| Path | What it is |
|---|---|
| 📝 `*.Rmd`, images, PDFs | Live pages and assets. Everything in the main folder is published, linked or not |
| ⚙️ `_site.yml` | Navigation menu and build settings |
| 🌍 `docs/` | The built site. Wiped on every build, so never edit it by hand |
| 🗄️ `_unused/` | Retired pages and assets: kept in Git, not on the site |
| 🔒 `_private/` | Ignored by Git, stays on your own machine |
| 📦 `renv.lock` | The exact R package versions used for the build |
| 🔗 `CNAME` | The custom domain, copied into `docs/` on every build. Do not delete |

💡 **Drafts:** a page whose name starts with `_`, such as `_draft.Rmd`, is not built. It is still visible here on GitHub once pushed.

---

<div align="center">

© DataKolektiv · [Impressum](https://datakolektiv.com/impressum.html)

</div>
