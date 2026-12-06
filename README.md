# hari-94.github.io

Personal portfolio site for Hari Prasath Ulaganathan, data analyst: SQL, dbt/Snowflake pipelines, BI reporting, and AI and automation tools.

Live at **https://hari-94.github.io**

## Layout

Built for a recruiter's first minute: plain HTML and CSS, no animation, no script except the visit counter.

1. Header: name, title, a two-line summary, Email / Résumé / LinkedIn / GitHub, verified credential badges, and four impact figures.
2. Experience.
3. Projects: one card each (what it solved, three results, the stack, the code). The full write-up sits behind "How it works".
4. Skills, education and certifications, contact.

## Contents

| File | Purpose |
| --- | --- |
| `index.html` | The whole site, a single self-contained page (styles inline, no build step) |
| `hari.jpg` | Portrait used in the header |
| `badges/` | Credential badge images, each linking to its verification page |
| `resume.pdf` | Résumé linked from the page |
| `resume.typ` | Résumé source (Typst, XCharter font) |
| `bgv-scheduling-flow.gif` | 48-second walkthrough, linked from the scheduling project (not autoplayed) |
| `bgv-scheduling-still.png` | One-page summary shown inside the scheduling project's "How it works" |
| `og-card.png` | Link preview image (Open Graph) for LinkedIn and other sites |

## Editing

There is no build step and no dependencies. Open `index.html`, edit, commit to `main`, and GitHub Pages redeploys within a minute.
