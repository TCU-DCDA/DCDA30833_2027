# JavaScript for Python Programmers

p5.js is JavaScript. If your intro course was in Python, you already know
how to think in variables, loops, conditions and functions. That logic carries
over unchanged; what changes is the punctuation. This sheet puts the two side by
side so you can translate what you know instead of starting over.

Read it once before Week 2, then keep it open beside your sketch.

---

## 1. The Big Difference: Braces, Not Indentation

In Python, indentation **is** the structure. In JavaScript, curly braces are the
structure, and indentation is only for the people reading it.

| Python | JavaScript |
|---|---|
| `if x > 10:` | `if (x > 10) {` |
| `    print("big")` | `  console.log("big");` |
| *(the block ends when the indent ends)* | `}` |

- **Every `{` needs a `}`.** A missing brace is the most common error in your
  first week. VS Code highlights the matching brace when your cursor is next to
  one; use that.
- **Conditions go in parentheses:** `if (x > 10)`, `while (alive)`.
- **Semicolons end statements.** JavaScript usually guesses right if you leave
  one out, but end each line with `;` anyway and you'll never have to wonder.
- **Indent anyway.** The browser ignores it, but you can't read your own code
  without it. Right-click → *Format Document* in VS Code fixes it for you.

---

## 2. Everyday Translations

| | Python | JavaScript |
|---|---|---|
| New variable | `x = 5` | `let x = 5;` |
| A value that never changes | `SIZE = 400` *(by convention)* | `const SIZE = 400;` |
| Change a variable | `x = x + 1` | `x = x + 1;` or `x++;` |
| Print to check a value | `print(x)` | `console.log(x);` *(or p5's `print(x);`)* |
| Comment | `# note` | `// note` |
| Multi-line comment | `"""..."""` | `/* ... */` |
| True / false / nothing | `True`, `False`, `None` | `true`, `false`, `null` |
| And / or / not | `and`, `or`, `not` | `&&`, `\|\|`, `!` |
| Equal? | `==` | `===` *(three)* |
| Not equal? | `!=` | `!==` |
| Whole-number division | `7 // 2` | `floor(7 / 2)` *(p5)* or `Math.floor(7 / 2)` |
| Power | `2 ** 3` | `2 ** 3` *(same)* |
| Remainder | `7 % 2` | `7 % 2` *(same)* |

**`let` the first time, never again.** Write `let x = 5;` when a variable is
born, and plain `x = 6;` after that. Writing `let x` twice in the same place is
an error.

**Use `===`.** JavaScript's `==` tries to be helpful by converting types first,
so `"5" == 5` is true. `===` compares without converting, which is what Python's
`==` does.

---

## 3. Conditions

```python
# Python
if mood == "calm":
    speed = 1
elif mood == "restless":
    speed = 4
else:
    speed = 2
```

```js
// JavaScript
if (mood === "calm") {
  speed = 1;
} else if (mood === "restless") {
  speed = 4;
} else {
  speed = 2;
}
```

`elif` becomes `else if`, two words.

---

## 4. Loops

The counting loop looks the least like Python, and you'll write it constantly.

```python
# Python
for i in range(10):
    print(i)
```

```js
// JavaScript
for (let i = 0; i < 10; i++) {
  console.log(i);
}
```

Read the three parts inside the parentheses as *start here; keep going while
this is true; after each pass, do this.* `i++` means "add one to `i`."

| Python | JavaScript |
|---|---|
| `for i in range(10):` | `for (let i = 0; i < 10; i++) {` |
| `for i in range(0, 400, 20):` | `for (let i = 0; i < 400; i += 20) {` |
| `for word in words:` | `for (let word of words) {` |
| `while alive:` | `while (alive) {` |

Watch the last-but-one: it's `of`, not `in`. JavaScript also has a `for...in`,
but it walks over positions and property names, not values. You almost never
want it.

---

## 5. Functions

```python
# Python
def wobble(x, amount):
    return x + amount * 0.5
```

```js
// JavaScript
function wobble(x, amount) {
  return x + amount * 0.5;
}
```

`def` becomes `function`, and the body goes in braces. Calling it is the same:
`wobble(200, 10)`.

---

## 6. Lists → Arrays, Dictionaries → Objects

| | Python | JavaScript |
|---|---|---|
| Make a list | `words = ["ash", "tide"]` | `let words = ["ash", "tide"];` |
| Add to the end | `words.append("salt")` | `words.push("salt");` |
| How many? | `len(words)` | `words.length` *(no parentheses)* |
| First / last | `words[0]`, `words[-1]` | `words[0]`, `words[words.length - 1]` |
| A slice | `words[1:3]` | `words.slice(1, 3)` |
| Make a dictionary | `p = {"x": 10, "y": 20}` | `let p = { x: 10, y: 20 };` |
| Read a value | `p["x"]` | `p.x` *(or `p["x"]`)* |

Negative indexes don't count from the end in JavaScript: `words[-1]` is just
`undefined`.

---

## 7. Strings

| Python | JavaScript |
|---|---|
| `f"size is {d}"` | `` `size is ${d}` `` *(backticks)* |
| `len(s)` | `s.length` |
| `s.upper()` | `s.toUpperCase()` |
| `s.split(" ")` | `s.split(" ")` *(same)* |
| `str(5)`, `int("5")` | `String(5)`, `Number("5")` |

---

## 8. p5.js Has No `main`

A Python script runs top to bottom and stops. A p5.js sketch doesn't. You write
two functions, and p5.js calls them for you:

```js
let x = 0;               // variables up here live as long as the sketch does

function setup() {       // runs once, at the start
  createCanvas(400, 400);
}

function draw() {        // runs again, about 60 times a second, forever
  background(20);
  circle(x, 200, 40);
  x = x + 1;             // the change carries into the next frame
}
```

You never call `setup()` or `draw()` yourself. That's the biggest shift from
Python: you're not writing a set of instructions that runs and stops; you're
writing a rule that runs every frame. A variable that has to remember something
between frames, such as a position, goes at the top, outside both functions.

Functions like `mousePressed()` and `keyPressed()` work the same way: define
them, and p5.js calls them when the event happens.

---

## 9. When It Breaks

Open the browser console (F12, or right-click → *Inspect* → **Console**). It's
the JavaScript equivalent of Python's traceback, and it names the line.

| The console says | Usually means |
|---|---|
| `Unexpected token` or `Unexpected end of input` | A missing `}` or `)`, often on an earlier line than the one named |
| `x is not defined` | A typo, or a variable made with `let` inside one function and used in another |
| `Identifier 'x' has already been declared` | You wrote `let x` twice |
| Nothing at all, and a blank page | Check the console anyway; then check that `index.html` loads `sketch.js` with that exact spelling |

**Case matters,** as in Python: `createCanvas` works, `createcanvas` doesn't.

---

See also the [HTML & CSS cheat sheet](html_css_cheatsheet.html) for the page
your sketch lives in, and the [p5.js 1.x reference](https://archive.p5js.org/reference/)
for every drawing function. (The course uses p5.js 1.9; the current p5js.org
reference describes version 2.)
