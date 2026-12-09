# DCDA 30833 — Creative Coding for the Humanities
### TCU · Spring 2027 · MW · Dr. Curt Rode

**Form = Content · Systems Dramatize States · Discovery over Expression**

**Start at the course site: <https://tcu-dcda.github.io/DCDA30833_2027/>.** It links every lab,
project, reading and deck week by week, and it is the authoritative index of assignments.

Your own work lives in your own repository, made from the course template in Week 1. See
[Student Repos & Deployment](https://tcu-dcda.github.io/DCDA30833_2027/context/github_classroom_structure.html).

## What's here

| | |
|---|---|
| [`context/syllabus.md`](context/syllabus.md) | How the course works: outcomes, ungrading, policies, schedule |
| [`context/student_calendar.md`](context/student_calendar.md) | Week by week, meeting by meeting, with dates |
| [`labs/`](labs/) | Labs 0–13, one technique each |
| [`projects/`](projects/) | Projects 1–6, the Final Project and the Final Portfolio |
| [`theory_sheets/`](theory_sheets/) | Cheat sheets: HTML & CSS, drawing, generative art, color, interactive poetry, sound |
| [`readings/`](readings/) | Bibliography and the viewings & readings packet |
| [`sketches/`](sketches/) | Live p5.js recreations of the precedent works |
| [`slide_decks/`](slide_decks/) | Decks for the conceptual framing weeks |
| [`context/`](context/) | The AI policy, collaboration, working from examples, and theory readings |

Each page exists twice: a `.md` file (the source) and an `.html` file (the page on the site).
Read either. `assets/`, `build.sh` and `check-links.sh` are the plumbing that publishes the site;
you can ignore them.

## Maintaining the site

The `.md` files are the source of truth; the `.html` files are generated. Edit Markdown, then:

```bash
bash build.sh        # regenerate HTML from Markdown (requires pandoc)
bash check-links.sh  # verify internal and external links
```

`index.html` is hand-maintained. Pushing to `main` publishes through GitHub Pages.
