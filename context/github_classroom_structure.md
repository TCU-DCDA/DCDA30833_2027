# Student Repositories & Workflow for DCDA 30833

How your course repository is organized, how you get it, and how your work goes live on GitHub Pages.

---

## Overview

Given the course's ungrading philosophy and emphasis on process over product, we use a **single-repo model**:

- **1 Course Repository** per student (all labs, projects, and portfolio in one place)

This minimizes overhead, shows the full semester arc in commit history, and naturally builds toward the final portfolio. Each student creates their copy from a shared **template repository** (details below).

---

## Repository Structure

### Course Repository (1 per student)

**Created from template:** [`DCDA30833-template`](https://github.com/TCU-DCDA/DCDA30833-template) (a GitHub *template repository* — see [Getting Your Repository](#getting-your-repository) below)

This is the layout by the **end** of the semester. The template starts you off
with Labs 0 and 1 and Project 1 already in place (starter files included). The
other project folders are there too, each holding a placeholder page until you
start that project; you add the other lab folders as you go.

```
dcda30833-[username]/
├── README.md
├── labs/
│   ├── lab-00-structure-surface/
│   │   ├── index.html
│   │   ├── style.css
│   │   └── reflection.md
│   ├── lab-01-rule-without-random/
│   │   ├── index.html
│   │   ├── sketch.js
│   │   └── reflection.md
│   ├── lab-02-random-without-design/
│   ├── lab-03-controlled-randomness/
│   ├── lab-04-one-hue-world/
│   ├── lab-05-palette-as-prison/
│   ├── lab-06-text-as-object/
│   ├── lab-07-prompt-as-material/
│   ├── lab-08-envelope-only/
│   ├── lab-09-rhythm-without-notes/
│   ├── lab-10-mapping-without-message/
│   ├── lab-11-three-mappings/
│   ├── lab-12-system-translation/
│   └── lab-13-failure-harvest/
├── projects/
│   ├── project-01-self-portrait/
│   │   ├── index.html
│   │   ├── sketch.js
│   │   ├── README.md           # Artist statement
│   │   ├── reflection.md       # Reflection questions
│   │   └── assets/
│   ├── project-02-generative-visual/
│   ├── project-03-color-composition/
│   ├── project-04-concrete-poem/
│   ├── project-05-generative-sound/
│   ├── project-06-data-driven/
│   └── final-project/
└── portfolio/
    ├── index.html              # GitHub Pages landing page
    ├── style.css
    └── reflection.html         # Semester reflection (public)
```

**Why one repo for everything:**
- Single point of truth for all student work
- Commit history shows full semester progression
- Natural foundation for final portfolio (already organized)
- One GitHub Pages site can serve everything
- Easier for instructor to review and provide feedback
- Reduces cognitive overhead (no juggling multiple repos)

**Trade-offs:**
- All work lives together, but each assignment is still turned in on its own: two links in its D2L dropbox (see [Turning In Work](#turning-in-work))
- Critique sessions require navigating to subfolders
- Larger repo size by end of semester

---

### Folder Structure Details

#### Labs (`labs/`)

Each lab folder contains:
```
lab-XX-[name]/
├── index.html          # HTML wrapper
├── sketch.js           # p5.js code (or style.css for Lab 0)
└── reflection.md       # 3-5 sentence reflection
```

#### Projects (`projects/`)

Each project folder contains:
```
project-XX-[name]/
├── index.html          # HTML wrapper
├── sketch.js           # Main code
├── README.md           # Artist statement (300-500 words)
├── reflection.md       # Answers to the project's reflection questions
├── ai_log.md           # From PROJECT 5 on, required (one line if you used no AI)
├── assets/             # Images, sounds, data files
└── process/            # Optional: screenshots, iterations, notes
```

#### Portfolio (`portfolio/`)

GitHub Pages serves from the repo root, so the portfolio lives at `/portfolio/` and every lab/project is reachable at its own path (see GitHub Pages Setup below):
```
portfolio/
├── index.html          # Landing page linking to all work
├── style.css           # Portfolio styling
└── reflection.html     # Semester reflection (public)
```

---

## Starter Templates

### Course Repo README (README.md)

```markdown
# DCDA 30833 — Creative Coding for the Humanities

[Your Name]

This repository contains all my work for DCDA 30833.

## Structure

- `labs/` — Weekly technique-focused exercises
- `projects/` — Major creative works with artist statements
- `portfolio/` — Final portfolio site and reflection

## Running Sketches

Preview locally with VS Code's Live Server extension, or view the live site.

## Portfolio

View my portfolio at: [GitHub Pages URL]
```

### Project README (projects/project-XX/README.md)

```markdown
# Project X — [Title]

**DCDA 30833 — Creative Coding for the Humanities**

## Artist Statement

[Write 300-500 words about your system: What rules govern it? What behaviors emerge? What did you discover?]

## Running the Sketch

Preview with Live Server, or view live at: [GitHub Pages URL]

## Process Notes

[Optional: Include iterations, failed experiments, or observations from development]
```

### Lab Starter (labs/lab-XX/sketch.js)

```js
// LAB XX — [Lab Name]
// DCDA 30833

function setup() {
  createCanvas(400, 400);
  // Your setup code here
}

function draw() {
  background(220);
  // Your system code here
}
```

### Lab Starter (labs/lab-XX/index.html)

```html
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Lab XX — [Lab Name]</title>
  <script src="https://cdnjs.cloudflare.com/ajax/libs/p5.js/1.9.0/p5.min.js"></script>
</head>
<body>
  <script src="sketch.js"></script>
</body>
</html>
```

### Lab Reflection (labs/lab-XX/reflection.md)

```markdown
# Reflection — Lab XX

1. [Response to reflection prompt 1]

2. [Response to reflection prompt 2]

3. [Response to reflection prompt 3]
```

### Portfolio Landing Page (portfolio/index.html)

```html
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>[Your Name] — DCDA 30833 Portfolio</title>
  <link rel="stylesheet" href="style.css">
</head>
<body>
  <header>
    <h1>[Your Name]</h1>
    <p>Creative Coding for the Humanities — Spring 2027</p>
  </header>

  <main>
    <section id="projects">
      <h2>Projects</h2>
      <ul>
        <li><a href="../projects/project-01-self-portrait/">Project 1: System Self-Portrait</a></li>
        <li><a href="../projects/project-02-generative-visual/">Project 2: Generative Visual Study</a></li>
        <li><a href="../projects/project-03-color-composition/">Project 3: Algorithmic Color</a></li>
        <li><a href="../projects/project-04-concrete-poem/">Project 4: Concrete Poem</a></li>
        <li><a href="../projects/project-05-generative-sound/">Project 5: Generative Sound</a></li>
        <li><a href="../projects/project-06-data-driven/">Project 6: Data-Driven System</a></li>
        <li><a href="../projects/final-project/">Final Project</a></li>
      </ul>
    </section>

    <section id="labs">
      <h2>Selected Labs</h2>
      <ul>
        <!-- Add links to your favorite labs -->
      </ul>
    </section>

    <section id="reflection">
      <h2>Final Reflection</h2>
      <p><a href="reflection.html">Read my semester reflection</a></p>
    </section>
  </main>
</body>
</html>
```

### Portfolio Reflection (portfolio/reflection.html)

The template's `portfolio/reflection.html` is your semester reflection, and it is
**public**: anyone with your portfolio link can read it. Replace each placeholder
with your own writing (600–900 words in total). Its six headings are the six
points in [Part B of the Final Portfolio](../projects/final_portfolio.html):
The Arc, The Turn, The Constraint That Worked, The Failure That Mattered,
Collaboration, and What I Would Build Next.

### Self-Evaluation (private, in D2L)

Your self-evaluation and proposed grade ([Part C](../projects/final_portfolio.html))
are **not** part of your repository. Submit them as a document in the **Final
Self-Evaluation** dropbox in D2L. Do not commit them anywhere: GitHub Pages
publishes every file in your repository, whether or not anything links to it.

---

## Getting Your Repository

The course has one **template repository**. You make your own copy of it once,
in Week 1, and use that copy all semester.

### Week 1

1. Open the [template repo](https://github.com/TCU-DCDA/DCDA30833-template) and click **"Use this template" → "Create a new repository."**
2. Set **Owner** to your own GitHub account, name it (e.g., `dcda30833-yourname`),
   choose **Public**, and click **Create repository**. You are now on *your*
   copy; check that the address shows your username, not `TCU-DCDA`.

   **Check that it isn't empty.** Your new repo should list the folders
   `labs`, `projects` and `portfolio`. If instead GitHub shows a "Quick setup"
   page with no files, you clicked **New repository** rather than **Use this
   template**. Delete it (Settings → General → Danger Zone → **Delete this
   repository**) and start again at step 1.
3. Enable GitHub Pages once (see [GitHub Pages Setup](#github-pages-setup)).
4. Work on LAB 0 in the browser: on your repo's page, press the period key
   (`.`) to open github.dev, VS Code running in the browser. Edit the files, then
   open the Source Control panel (the branching icon), type a short message, and
   click **Commit & Push**. Your live page updates about a minute later.
5. When LAB 0 is done, turn it in: submit its **folder URL** and **live URL**
   in the LAB 0 dropbox in D2L (see [Turning In Work](#turning-in-work)).

That's all for Week 1: copy the template, enable Pages, and build Lab 0 in the
browser. You need a GitHub account and a browser, nothing installed.

### Week 2: Work on Your Laptop

From LAB 1 on, you work on your own laptop. We do this setup in the first 15
minutes of Monday's class in Week 2; do it beforehand if you can.

1. Install [Visual Studio Code](https://code.visualstudio.com/), then its
   **Live Server** extension (Extensions panel → search "Live Server" →
   Install).
2. Install [GitHub Desktop](https://desktop.github.com/) and sign in with your
   GitHub account.
3. Clone **your copy**, not the template:
   - **GitHub Desktop:** File → Clone repository → pick `dcda30833-yourname` →
     choose where to save it → Clone.
   - **Command line:** on your repo's page, click the green **Code** button and
     copy the HTTPS URL, then run `git clone [url]` and `cd [repo-name]` to move
     into the new folder.
4. Open the cloned folder in VS Code (File → Open Folder). Your Lab 0 work is
   already there, because you committed it to the same repo.
5. Turn on two-factor authentication if GitHub hasn't made you do it yet
   (Settings → Password and authentication), with an authenticator app on your
   phone.

### Turning In Work

Every lab and project is turned in the same way. In that assignment's
**D2L dropbox**, submit two links:

1. **The GitHub URL of its folder**, e.g.
   `https://github.com/[username]/[repo-name]/tree/main/labs/lab-00-structure-surface`
   (open the folder on GitHub and copy the address bar)
2. **Its live URL**, e.g.
   `https://[username].github.io/[repo-name]/labs/lab-00-structure-surface/`

Open both links yourself before you submit. If the live one doesn't load, see
[Troubleshooting](#troubleshooting-the-common-failures).

---

## Workflow for Students

### Initial Setup (Weeks 1–2)

1. Create your repo from the [course template](https://github.com/TCU-DCDA/DCDA30833-template) ("Use this template" → "Create a new repository"), or accept the GitHub Classroom link if your section uses it
2. **Enable GitHub Pages now, not at the end of the semester** (Settings → Pages → Source: Deploy from a branch → Branch: `main`, folder: `/ (root)` → Save). Once Lab 0 is pushed, it is live on the web — and so is every lab and project after it. Deployment becomes a routine part of each assignment, not a finals-week scramble.

3. Build LAB 0 in the browser, in github.dev (see [Week 1](#week-1))
4. In Week 2, clone your repo, open it in VS Code, and get to know the folder
   structure (see [Week 2](#week-2-work-on-your-laptop))

Your live site root will be:
`https://[username].github.io/[repo-name]/`

### Weekly Lab Workflow

1. Pull latest (if working across machines): `git pull`
2. Find or make the lab's folder. **Labs 0 and 1 are already in your repo**
   with their starter files; work in those. From Lab 2 on, create
   `labs/lab-XX-name/` and add `index.html`, `sketch.js`, and `reflection.md`
   (copying Lab 1's `index.html` is the easiest way to get a working wrapper;
   for Labs 8 and 9, add the Tone.js `<script>` line the lab gives you)
3. Add a link to the new lab in `labs/index.html`, below the line for Lab 1
4. Code, experiment, break things, previewing with Live Server (see
   [Previewing Locally](#previewing-locally))
5. Commit frequently with meaningful messages
6. Write `reflection.md` before the due date
7. Commit the finished work, **including the reflection**
8. Push to GitHub: `git push`, then open your Labs page live and follow the
   new link, to check both the link and the sketch
9. Submit the folder URL and live URL in the lab's D2L dropbox

### Project Workflow

Project 1 comes with starter files. Every other project already has its folder,
holding a placeholder page, and links on your Projects page and portfolio, so
you don't add any links.

1. Navigate to `projects/` and find your project folder
2. Replace the placeholder `index.html` with a copy of Project 1's (for
   PROJECT 5, copy your Lab 8 wrapper instead: it already loads Tone.js), and
   add your `sketch.js`
3. Develop iteratively, previewing with Live Server and committing often
4. Document process in `process/` folder (optional but encouraged)
5. Write your artist statement in `README.md` (300–500 words; the Final
   Project's goes in `statement.md`), ending with the 2–3 questions you most
   want addressed in feedback, and your reflection in `reflection.md`
6. From PROJECT 5 on, keep `ai_log.md` (one line if you used no AI)
7. Push final version before critique, then open the project from your live
   Projects page and portfolio: if you see the placeholder, the new
   `index.html` wasn't pushed
8. Submit the folder URL and live URL in the project's D2L dropbox
9. Be prepared to run code live in class

### Previewing Locally

There are two ways to look at your work before you push, and they behave
differently:

- **Opening the file** (double-clicking `index.html`; the address starts with
  `file://`) works for Lab 0 and for any sketch that is only code.
- **A local server** (VS Code's **Live Server** extension: right-click
  `index.html` → **Open with Live Server**; the address starts with
  `http://127.0.0.1`) works for everything, and reloads on every save.

Make Live Server your habit from Week 2. Once a sketch loads a file, such as
the CSV or JSON data in LAB 10 and PROJECT 6, a font or a sound, the browser
blocks it when the page comes from `file://`, and the sketch stays blank. Your
live GitHub Pages URL is served, so it always loads files.

### End of Semester

1. Populate `portfolio/index.html` with links to your best work
2. Write your final reflection in `portfolio/reflection.html` (public), and
   submit your self-evaluation in the Final Self-Evaluation dropbox in D2L
   (private; never in your repository)
3. Confirm GitHub Pages is still serving (enabled back in Week 1) — your work has been live all semester
4. In the Final Portfolio dropbox in D2L, submit your repository's GitHub URL and your portfolio URL: `https://[username].github.io/[repo-name]/portfolio/`

---

## Git Basics

You need only a little Git. In Week 1, github.dev's **Commit & Push** button
does it for you; we cover the rest in Week 2, when you clone your repo.

**Essential commands:**
```bash
git clone [url]          # Get your copy (once, at start)
cd [repo-name]           # Move into it: run every other command from inside this folder
git pull                 # Download any changes
git add .                # Stage all changes
git commit -m "message"  # Save snapshot
git push                 # Upload to GitHub
```

**GUI Alternative:** You can use GitHub Desktop or VS Code's built-in Source Control panel to avoid command line entirely. Both work well for this workflow.

**First time on the command line?** Two one-time steps:
- **Tell Git who you are** before your first commit:
  `git config --global user.name "Your Name"` and
  `git config --global user.email "you@example.com"` (use the email on your
  GitHub account). See GitHub's
  [setting your username in Git](https://docs.github.com/en/get-started/git-basics/setting-your-username-in-git).
- **Signing in to push:** GitHub no longer accepts your account password on the
  command line. The simplest fix is to sign in to GitHub Desktop, which stores
  your login; otherwise Git will ask you to sign in through the browser, or you
  can use a [personal access token](https://docs.github.com/en/authentication/keeping-your-account-and-data-secure/managing-your-personal-access-tokens).
  GitHub Desktop users can skip both steps.

**Commit message tips:**
- Describe what changed: "Add color variation to grid"
- Note experiments: "Try noise instead of random"
- Mark milestones: "Complete Lab 3 reflection"

---

## GitHub Pages Setup

You enable GitHub Pages **once, in Week 1**, and it serves your work for the rest of the semester.

1. Go to repo Settings → Pages
2. Source: Deploy from a branch
3. Branch: `main`, folder: **`/ (root)`**
4. Save

**Serve from the repo root, not `/portfolio`.** GitHub Pages' branch-source menu only offers `/ (root)` or `/docs` — an arbitrary subfolder like `/portfolio` is not selectable. Serving from root is also what makes *every* lab and project live, not just the portfolio.

### URL structure

With root serving, everything is reachable by its folder path:

| Work | Live URL |
|------|----------|
| Repo root | `https://[username].github.io/[repo-name]/` |
| Final portfolio | `https://[username].github.io/[repo-name]/portfolio/` |
| Any lab | `https://[username].github.io/[repo-name]/labs/lab-03-controlled-randomness/` |
| Any project | `https://[username].github.io/[repo-name]/projects/project-01-self-portrait/` |

A URL resolves to a folder only if that folder contains an `index.html`. Your repo root already has one, a landing page linking to Labs, Projects, and Portfolio; make it your own as the semester goes on.

**Your first live check:** after enabling Pages, open your Lab 0 page directly at
`https://[username].github.io/[repo-name]/labs/lab-00-structure-surface/`. The
root URL shows the landing page, not Lab 0.

### Troubleshooting (the common failures)

- **Your new repo is empty** (a "Quick setup" page, no `labs` folder): it was made with **New repository**, not **Use this template**, so the starter files never arrived. Delete it and create it again from the template (see [Getting Your Repository](#getting-your-repository)).
- **Blank page / 404 right after enabling:** the first build usually takes a minute or two but can take up to 10. Check **Settings → Pages**: when it shows "Your site is live at…", click **Visit site**. The **Actions** tab shows the build in progress. Don't change settings while it's still building.
- **404 on a sketch folder:** that folder is missing an `index.html`, or the URL doesn't match the folder name.
- **Works locally, blank when live:** almost always a **case-sensitivity** mismatch. GitHub Pages is case-sensitive; `Sketch.js` referenced as `sketch.js` fails on the server though it worked on macOS/Windows. Match capitalization exactly.
- **Sketch loads but is empty:** open the browser console (F12). A failed `<script src>` path or a missing library tag is the usual cause.
- **Blank locally, fine when live:** you opened `index.html` from `file://` and the sketch loads a data, font or sound file. Use Live Server (see [Previewing Locally](#previewing-locally)).
- **A project page still shows "Not built yet":** that's the template's placeholder. Replace its `index.html` with your wrapper and push.
- **Old version showing:** the browser cached it — hard-refresh (Cmd/Ctrl+Shift+R), and confirm the latest commit was actually pushed.
