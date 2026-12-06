# Tomasz Sabała: CV presets

LaTeX CV built on [Awesome CV](https://github.com/posquit0/Awesome-CV) (CC BY-SA 4.0), using a tweaked class (`awesome-cv-manager.cls`). Build with XeLaTeX.

Every preset has the same leadership core: the summary opens with leadership, and the first Pega bullets cover the team, people growth and the people cycle. The second wing changes the headline, the rest of the summary, the remaining bullets and the skills.

| Preset | Headline | Use for |
|---|---|---|
| `em-core` | Engineering Manager · Data & Platform · Python | People- and process-focused EM roles (default EM) |
| `em-platform` | Engineering Manager · Platform & DevOps · Python | Platform, infrastructure, DevOps and reliability teams |
| `em-techlead` | Engineering Manager · Tech Lead · Python | Hands-on team lead / tech lead roles in Python software teams |
| `sm-data` | Senior Manager · Data & AI · Data Engineering | Head of Data, data platform manager, DS/DE manager |
| `sm-data-techlead` | Senior Manager · Data Engineering Tech Lead · Databricks | Hands-on data engineering lead roles, especially Databricks |
| `sm-consulting` | Senior Manager · Data & AI Delivery · Client Engagement | Consulting, engagement lead, delivery lead, solution roles |
| `po-data` | Senior Manager · Data Platform & Data Products · Databricks | Data Product Owner and data platform product roles (roadmap, backlog, Lakehouse) |
| `sm-data-original` | Senior Manager · Data & AI · Data Engineering | The original cv_manager, kept verbatim for now (older wording) |

## Build

```
bash build.sh em-core       # one preset → build/pdf/em-core.pdf
bash build.sh               # every preset
```

## Layout

```
main.tex                    the only template (header, contact details, section order)
blocks/entries.tex          job headers for Pega and Fjelltopp (titles, dates, location)
blocks/pega.tex             Pega bullet bank: one macro per bullet
blocks/fjelltopp.tex        Fjelltopp bullet bank: one macro per bullet
blocks/earlier.tex          UNICEF + Pega 2014 (shared by every preset)
blocks/education.tex        education (shared)
presets/<name>/preset.tex   headline + which bullets, in which order
presets/<name>/summary.tex
presets/<name>/skills.tex
awesome-cv-manager.cls      document class
fonts/, sabala_cv_small.png fonts and photo
```

## Rules baked into the bullet bank

- Pega in the past tense; dates "Jun. 2025 - Present"; team "up to 7".
- Fjelltopp team of 5; "10+ projects"; UNAIDS ADR "40+ countries".
- Bold sparingly: the two numbers in the summary, team size, and one key phrase per entry at most.
- Only claims from `job_hunting/claims-and-gaps.md`.

## Tailoring for one application

Prefer swapping bullets in the preset. If a role really needs its own text, copy the preset folder to `presets/<company>/` and edit it; `bash build.sh <company>` builds it. Fix shared wording in `blocks/`, so every preset picks it up.
