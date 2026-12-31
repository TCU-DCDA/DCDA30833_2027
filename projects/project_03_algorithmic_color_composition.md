# PROJECT 3 --- Algorithmic Color Composition

**Course:** DCDA 30833 --- Creative Coding for the Humanities\
**Due:** Week 6 (Wednesday)\
**Tools:** p5.js\
**Submission:** In the PROJECT 3 dropbox in D2L, your project folder's GitHub URL and its live URL (the folder holds your artist statement and reflection)\
**Cover memo:** In the same dropbox, a few lines asking the questions you most want feedback on: where you're stuck, what you're unsure of, what didn't work ([syllabus](../context/syllabus.html#course-assignments--final-grade))

------------------------------------------------------------------------

## Purpose

This project shifts your attention from **form and motion** to **color
as a system**.

Color is not decoration here. It is:

-   structure
-   behavior
-   constraint
-   identity

You will build a generative system where **color rules drive the
composition**.

This project synthesizes:

-   **PROJECT 2 --- Generative Visual Study**
-   **LAB 4 --- One-Hue World**
-   **LAB 5 --- Palette as Prison**

------------------------------------------------------------------------

## Precedents --- System Autopsy (In-Class)

> **How examples work in this course:** you will always be shown examples ---
> but here, an example is a **system to take apart, not an image to
> reproduce.** You'll see how a work was made, and the range of outcomes its
> rules can produce, more often than a single finished "right answer." There is
> no result to match: a strong system can generate many different outcomes,
> including ones no one has made yet.

*Why take other makers' work apart? Because you are always collaborating with what came before — the autopsy just makes it deliberate. See [Collaboration in Computer Art](../context/collaboration.html).*

Before you build, take apart how others have treated color as a system
rather than decoration. The point is not to imitate a palette but to
**reverse-engineer behavior**: recover the rules that govern *which*
colors appear, *where*, and *how often.*

**Look at:**

-   **Josef Albers --- *Homage to the Square*:** color as relational and
    behavioral --- the same color reads differently depending on its
    neighbors.
-   **Gerhard Richter --- *Color Charts*:** a fixed palette arranged by
    chance within a strict system (the logic behind this course site).
-   **Bridget Riley:** systematic color and the perceptual effects of
    constrained repetition.

**Where to find them (free):**

-   Josef Albers — [the Albers Foundation](https://www.albersfoundation.org/), a [p5.js recreation](https://medium.com/@romapandya49/making-a-generative-recreation-of-paintings-by-vera-molnar-and-josef-albers-in-p5-js-436ce07462e7), and our own [live recreation](../sketches/homage.html)
-   Gerhard Richter — [The Met's *Painting After All* exhibition guide](https://www.metmuseum.org/exhibitions/listings/2020/gerhard-richter-painting-after-all/exhibition-guide): open "Chromatic Abstractions" for the *Color Charts* in the gallery
-   Bridget Riley — [*True Stripes* at Tate Etc](https://www.tate.org.uk/tate-etc/issue-66-summer-2025/true-stripes-bridget-riley) (view-only; observe the system)

**Autopsy questions (ask of each):**

1.  What is the color rule? Could you restate it as a few lines of
    pseudocode?
2.  What is fixed about the palette, and where does selection or chance
    enter?
3.  Which single constraint is doing the most work?
4.  What state or behavior does the color system dramatize, setting aside
    "what it means"?
5.  If you changed one rule, what would happen?

*In class: examine 2--3 of these together at the project's launch
(~10--15 minutes), then carry the same questions into your own build.*

------------------------------------------------------------------------

## Core Requirements

Your system must:

-   Be **fully generative**
-   Use:
    -   a **restricted palette**
    -   or a **single-hue system**
-   Demonstrate:
    -   value shifts
    -   saturation changes
    -   or probabilistic color behavior
-   Maintain a consistent **color identity**
-   Produce variation over time or refresh

------------------------------------------------------------------------

## Color System Requirements

You must choose **one**:

1.  **Single-Hue System**
    -   One hue
    -   All variation through value and saturation
2.  **Limited Palette System**
    -   3--5 colors maximum
    -   All selections chosen probabilistically from this palette

You may not use unconstrained RGB randomness.

------------------------------------------------------------------------

## Technical Requirements

-   Use **p5.js**
-   Default canvas: `400 × 400`
-   No images
-   No external data
-   Color must be generated algorithmically

------------------------------------------------------------------------

## Process Documentation Requirements

Your project folder must include:

-   `index.html` and `sketch.js`
-   A `README.md` artist statement (300--500 words) addressing:
    -   the palette or hue system
    -   how variation is produced
    -   what constraints shape color behavior
    -   End with **2--3 questions** you most want addressed in feedback (they count toward the word range)
-   `reflection.md`: your answers to the reflection questions below

------------------------------------------------------------------------

## Reflection (5--7 Sentences)

Answer in `reflection.md` in your project folder.

How did limiting color change your thinking? Which color rule mattered
most? Did structure or color feel more dominant in this system? What
surprised you visually?

------------------------------------------------------------------------

## How This Project Fits the Course Arc

This project trains you to treat **color as behavior**, not surface.

In Week 6, while you finish this project, the course applies systems
thinking to **drawing and mark-making** (particles, stroke, and gesture).
After it, in Week 7, the material becomes **text**.

------------------------------------------------------------------------

*End of PROJECT 3*
