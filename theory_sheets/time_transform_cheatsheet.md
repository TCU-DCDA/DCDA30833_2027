# Time & Transformation

A p5.js sketch doesn't draw a picture. It runs a rule sixty times a second, and
whatever you see is what the rule does over time. This sheet covers the
pieces LAB 1 and PROJECT 1 are built from: the clock, the waves, the loop, and
the transformations that move the canvas itself. None of it uses chance.

Keep it open beside your sketch from Week 2 on. For the punctuation, see
[JavaScript for Python Programmers](js_for_python_cheatsheet.html).

---

## 1. The Frame Loop

```js
function setup() {        // runs once, when the page loads
  createCanvas(400, 400);
}

function draw() {         // runs again every frame, about 60 times a second
  background(20);         // paint over the last frame
  circle(200, 200, 80);
}
```

- **You never call `setup()` or `draw()`.** p5.js calls them. There is no
  `main`.
- **`background()` erases.** Leave it out and every frame paints over the last
  one: a smear, or a trail, if you want one.
- **Save to see a change.** Live Server reloads the page only when the file is
  saved. In VS Code, an unsaved file shows a dot on its tab.

---

## 2. Where Things Are

- The origin, `(0, 0)`, is the **top-left corner**. `x` grows to the right and
  `y` grows **down**.
- `width` and `height` are the canvas size, so `(width / 2, height / 2)` is the
  center.
- `circle(x, y, d)` is drawn from its center. `rect(x, y, w, h)` is drawn from
  its top-left corner unless you put `rectMode(CENTER)` in `setup()`, as the
  LAB 1 starter does; then rectangles are drawn from their center too.

| Color | Code |
|---|---|
| A gray, from 0 (black) to 255 (white) | `fill(240);` or `background(20);` |
| Red, green, blue, each 0–255 | `fill(255, 120, 0);` |
| No outline / no fill | `noStroke();` / `noFill();` |
| Outline color and thickness | `stroke(200); strokeWeight(2);` |

Colors and outlines stay set until you change them, for every shape that
follows.

---

## 3. The Clock: `frameCount`

`frameCount` is the number of frames drawn so far: 1, 2, 3, and up, forever.
Anything that reads it changes over time.

```js
circle(frameCount, 200, 40);   // slides right, and leaves the canvas forever
```

**Scale it before you use it.** Raw `frameCount` climbs by 60 every second,
which is too fast for most rules. The LAB 1 starter makes a slower clock:

```js
let t = frameCount * 0.02;     // climbs by about 1.2 every second
```

Change `0.02` and you change the tempo of everything that reads `t`. A rate is
a temperament: `0.005` is patient, `0.1` is frantic.

**Make it repeat with `%`.** `%` gives the remainder after dividing, so
`frameCount % 120` counts 0 to 119, then starts over.

```js
circle(frameCount % width, 200, 40);   // crosses, then returns to the left
```

---

## 4. Waves: `sin()` and `cos()`

`sin(t)` swings smoothly between **−1 and 1**, forever, as `t` climbs. Scale
and shift it to get the range you want:

```js
let d = 80 + 40 * sin(t);   // 80 ± 40, so between 40 and 120
circle(0, 0, d);            // a circle that breathes
```

The pattern is always **center + amount × sin(t)**.

- **Speed:** `sin(t * 3)` swings three times as fast.
- **Offset:** `sin(t + 1)` is the same wave, a little ahead. Give each shape a
  different offset and they stop moving together (see section 5).
- **`cos(t)`** is the same wave, a quarter turn behind `sin(t)`. Used together
  they trace a circle:

```js
let x = 100 * cos(t);
let y = 100 * sin(t);
circle(x, y, 20);           // orbits the origin at a distance of 100
```

(Because `y` counts down, it orbits clockwise.)

---

## 5. Repetition: `for` Loops

```js
for (let i = 0; i < 9; i++) {
  // runs 9 times, with i = 0, 1, 2 ... 8
}
```

In Python this is `for i in range(9):`. Read it as *start `i` at 0; keep going
while `i < 9`; add one each pass.*

**One rule plus an offset** is the move behind most of LAB 1:

```js
for (let i = 0; i < 9; i++) {
  let x = (i - 4) * 40;               // nine positions, centered on 0
  let d = 20 + 15 * sin(t + i * 0.5); // the same rule, a little later each time
  circle(x, 0, d);
}
```

Every circle follows the same rule, and a wave runs across the row. No line of
the code describes a wave.

**A grid is a loop inside a loop:**

```js
for (let row = 0; row < 5; row++) {
  for (let col = 0; col < 5; col++) {
    let x = (col - 2) * 60;
    let y = (row - 2) * 60;
    circle(x, y, 20 + 10 * sin(t + row + col));
  }
}
```

---

## 6. Transformation: Moving the Canvas, Not the Shape

`translate()`, `rotate()` and `scale()` don't move a shape. They move the
**coordinate system**, and every shape drawn afterward lands in the moved
system.

```js
translate(width / 2, height / 2);   // (0, 0) is now the center of the canvas
circle(0, 0, 80);                   // so this circle is centered
```

After `translate()`, negative coordinates are normal: `(-100, 0)` is 100 to the
left of the new origin.

**`rotate()` turns the whole coordinate system** around the current origin:

```js
translate(width / 2, height / 2);
rotate(t);
circle(100, 0, 20);   // "100 to the right" keeps turning, so the circle orbits
```

- **`rotate()` takes radians, not degrees.** A full turn is `TWO_PI`, about
  6.28. `rotate(frameCount)` turns a whole radian (about 57°) every frame, a
  blur. Use a scaled clock: `rotate(t)` or `rotate(t * 0.5)`.
- **`scale(s)`** multiplies sizes: `scale(2)` doubles everything after it,
  outlines included. `scale(1 + 0.2 * sin(t))` makes the whole drawing
  breathe.
- **Order matters.** `translate()` then `rotate()` spins a shape in place at
  its new spot. `rotate()` then `translate()` swings it around the old origin.

**Transformations add up within a frame, then reset.** Two `rotate(0.1)` calls
in a row turn by `0.2`. But every time `draw()` starts over, the coordinate
system is back to normal, so `rotate(t)` doesn't speed up frame after frame;
it's `t` that grows.

---

## 7. `push()` and `pop()`: Transforming One Thing at a Time

Rotate inside a loop and every shape after the first is affected by all the
rotations before it. `push()` saves the coordinate system; `pop()` puts it back.

```js
translate(width / 2, height / 2);
for (let i = 0; i < 9; i++) {
  push();                        // save
  translate((i - 4) * 40, 0);    // move to this shape's spot
  rotate(t + i * 0.3);           // turn around its own center
  rect(0, 0, 25, 25);            // with rectMode(CENTER) in setup()
  pop();                         // restore, ready for the next one
}
```

Every `push()` needs a `pop()`, like braces. Without them, the row would swing
around the center as one piece.

---

## 8. When It Breaks

Open the browser console: F12, or right-click → *Inspect* → **Console**. It
names the error and the line.

| What you see | Usually means |
|---|---|
| A blank page, and `circel is not defined` (or similar) | A misspelled function name. Case matters: `frameCount`, not `framecount` |
| Everything spins in a blur | `rotate(frameCount)`: scale the clock first |
| Shapes stuck in the top-left corner | `translate()` is missing, or comes after the shapes |
| The whole row swings instead of each shape turning | Missing `push()` / `pop()` around each shape |
| A smear instead of motion | `background()` is missing from `draw()`, or it's in `setup()` |
| Your change doesn't show | The file isn't saved, or you're looking at the live URL before pushing |

The [JavaScript for Python Programmers](js_for_python_cheatsheet.html#9-when-it-breaks)
sheet covers the syntax errors.

---

See also the [p5.js 1.x reference](https://archive.p5js.org/reference/) for
every function here. (The course uses p5.js 1.9; the current p5js.org reference
describes version 2.)
