# LAB 1 --- Rule Without Random

**Course:** DCDA 30833 --- Creative Coding for the Humanities\
**Due:** Week 2 (Wednesday)\
**Tools:** p5.js\
**Submission:** In the LAB 1 dropbox in D2L, your lab folder's GitHub URL and its live URL\
**Cover memo:** In the same dropbox, a few lines asking the questions you most want feedback on: where you're stuck, what you're unsure of, what didn't work ([syllabus](../context/syllabus.html#course-assignments--final-grade))

------------------------------------------------------------------------

## Before You Start

**This is the first lab you build on your own laptop.** If you haven't
installed VS Code, its Live Server extension and GitHub Desktop, we do it in the
first 15 minutes of Monday's class, then copy your repo onto your laptop
([steps](../context/github_classroom_structure.html#week-2-work-on-your-laptop)).

**Your files** are already in your repo, in `labs/lab-01-rule-without-random/`:
an `index.html` that loads p5.js and then your `sketch.js`, a `sketch.js`
starter, and a `reflection.md`. Open your repo's folder in VS Code, right-click
`index.html`, and choose **Open with Live Server**. The page reloads every time
you save. When it works, commit and push from GitHub Desktop, and check the live
URL a minute later.

**If your intro course was in Python,** read the
[JavaScript for Python Programmers](../theory_sheets/js_for_python_cheatsheet.html)
sheet first. p5.js is JavaScript: the logic you already know carries over, and
the sheet translates the punctuation.

**Everything this lab uses** --- `frameCount`, `sin()`, loops, `translate()`,
`rotate()`, `push()` and `pop()` --- is on the
[Time & Transformation cheat sheet](../theory_sheets/time_transform_cheatsheet.html),
with the examples from Monday's session.

------------------------------------------------------------------------

## Purpose

This lab demonstrates that **emergent behavior does not require
randomness**.

You will build a system that evolves over time using:

-   loops
-   math
-   repetition
-   transformation
-   `frameCount`

You are **not allowed** to use randomness of any kind.

------------------------------------------------------------------------

## Restrictions

You **may use**:

-   `for` loops
-   `sin()` and `cos()`
-   `frameCount`
-   `translate()`, `rotate()`, `scale()`, with `push()` and `pop()`
    around them
-   loops inside loops (for grids)
-   arithmetic operators, including `%`
-   color and shape functions: `fill()`, `stroke()`, `circle()`, `rect()`,
    and the rest

You **may not use**:

-   `random()`
-   `noise()`
-   shuffled arrays
-   external data

------------------------------------------------------------------------

## Suggested System Prompts (Choose One)

-   Breathing circles\
-   Rotating grid\
-   Orbiting shapes\
-   Pulsing waves\
-   Expanding lattice

Or invent your own system behavior.

------------------------------------------------------------------------

## Starter Template

``` js
function setup() {
  createCanvas(400, 400);
  rectMode(CENTER);
}

function draw() {
  background(20);
  let t = frameCount * 0.02;

  translate(width / 2, height / 2);

  // Build your rule-based system here
}
```

------------------------------------------------------------------------

## Reflection (3--5 Sentences)

Answer briefly, in `reflection.md`:

1.  What rule or formula controlled your system?
2.  What surprised you about the resulting behavior?
3.  How did this differ from drawing something by hand?

------------------------------------------------------------------------

## What This Lab Prepares You For

Next week, you will introduce:

-   randomness
-   probability
-   controlled variation

This lab ensures you can **design structure before adding chance**.
