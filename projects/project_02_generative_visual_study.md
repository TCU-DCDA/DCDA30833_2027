# PROJECT 2 --- Generative Visual Study

**Course:** DCDA 30833 --- Creative Coding for the Humanities\
**Due:** Week 4 (Wednesday)\
**Tools:** p5.js\
**Submission:** In the PROJECT 2 dropbox in D2L, your project folder's GitHub URL and its live URL (the folder holds your artist statement and reflection)\
**Cover memo:** In the same dropbox, a few lines asking the questions you most want feedback on: where you're stuck, what you're unsure of, what didn't work ([syllabus](../context/syllabus.html#course-assignments--final-grade))

------------------------------------------------------------------------

## Purpose

This project synthesizes:

-   **LAB 1 --- Rule Without Random**
-   **LAB 2 --- Random Without Design**
-   **LAB 3 --- Controlled Randomness**

You will design a **generative visual world** governed by:

-   rules
-   chance
-   constraint

------------------------------------------------------------------------

## Precedents --- System Autopsy (In-Class)

> **How examples work in this course:** you will always be shown examples ---
> but here, an example is a **system to take apart, not an image to
> reproduce.** You'll see how a work was made, and the range of outcomes its
> rules can produce, more often than a single finished "right answer." There is
> no result to match: a strong system can generate many different outcomes,
> including ones no one has made yet.

*Why take other makers' work apart? Because you are always collaborating with what came before — the autopsy just makes it deliberate. See [Collaboration in Computer Art](../context/collaboration.html).*

Before you build, take apart how others have made generative systems.
The point is not to imitate a look but to **reverse-engineer behavior**:
treat each work as a rule set to recover, not a style to copy. Pay
special attention to *where chance is let in and how it is bounded.*

**Look at:**

-   **Casey Reas --- *Process* / *Software Structures*:** short written
    instructions that produce open-ended generative behavior.
-   **Tyler Hobbs --- *Fidenza*:** flow fields and controlled randomness;
    wide variation held together by a tight constraint system.
-   **Georg Nees / Frieder Nake:** 1960s computer art --- randomness
    deliberately bounded by rules.

**Where to find them (free):**

-   Casey Reas — [*Software Structures* at Whitney artport](https://artport.whitney.org/commissions/software-structures-2016/text.html) (text structures + code)
-   Tyler Hobbs — the essays [*Flow Fields*](https://www.tylerxhobbs.com/words/flow-fields) and [*Fidenza*](https://www.tylerxhobbs.com/words/fidenza) (read these, not the NFT marketplace)
-   Georg Nees — a [*Schotter* tutorial](https://www.artsnova.com/Nees_Schotter_Tutorial.html), an [OpenProcessing recreation](https://openprocessing.org/sketch/144930), and our own [live recreation](../sketches/schotter.html)

**Autopsy questions (ask of each):**

1.  What is the generating rule? Could you restate it as a few lines of
    pseudocode?
2.  What is fixed, and where does chance enter --- and what keeps it from
    becoming noise?
3.  Which single constraint is doing the most work?
4.  What state or behavior does the system dramatize, setting aside
    "what it means"?
5.  If you changed one rule, what would happen?

*In class: examine 2--3 of these together at the project's launch
(~20--30 minutes), then carry the same questions into your own build.*

------------------------------------------------------------------------

## Core Requirements

-   Must be a **generative system**
-   Must use:
    -   randomness
    -   probability
    -   constraints
-   Must show **variation across time or refresh**
-   Must maintain a **clear system identity**

------------------------------------------------------------------------

## Technical Requirements

-   Use **p5.js**
-   Default canvas: `400 × 400`
-   No images
-   No external data

------------------------------------------------------------------------

## Process Documentation Requirements

Your project folder must include:

-   `index.html` and `sketch.js`
-   A `README.md` artist statement (300--500 words) addressing:
    -   What rules govern the system?
    -   How do chance and constraint work together in it?
    -   What did you discover by building it?
    -   End with **2--3 questions** you most want addressed in feedback (they count toward the word range)
-   `reflection.md`: your answers to the reflection questions below

------------------------------------------------------------------------

## Reflection (5--7 Sentences)

Answer in `reflection.md` in your project folder.

What rule defines the system?\
Where does randomness enter?\
What constraint mattered most?

------------------------------------------------------------------------

## Course Arc

This project establishes full **generative behavior design**.
