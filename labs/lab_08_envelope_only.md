# LAB 8 — Envelope Only

**Course:** DCDA 30833 — Creative Coding for the Humanities\
**Due:** Week 9 (Wednesday)\
**Tools:** p5.js + Tone.js\
**Bring:** headphones, to every class in Weeks 9–11 (wired if you can)\
**Submission:** In the LAB 8 dropbox in D2L, your lab folder's GitHub URL and its live URL\
**Cover memo:** In the same dropbox, a few lines asking the questions you most want feedback on: where you're stuck, what you're unsure of, what didn't work ([syllabus](../context/syllabus.html#course-assignments--final-grade))

---

## Purpose

This lab introduces **sound as an expressive system**, not a soundtrack.

You will build a sketch that uses **only one pitch**, with all variation coming from:

- attack (how quickly the sound begins)
- decay (how quickly it falls from peak)
- sustain (the held level)
- release (how it fades after you let go)

By stripping away melody, rhythm, and harmony, you will discover how much **character, motion, and emotion** can emerge from a single note shaped differently over time.

This is the sonic equivalent of Lab 4's one-hue constraint: one frequency, many envelopes.

---

## Core Idea

You are not composing a *melody*.

You are designing a **sound behavior system**.

One pitch. Many shapes.

The envelope *is* the expression. A plucked string and a bowed string can play the same note—what makes one feel sharp and the other feel gentle is the envelope. How a sound moves through time matters more than what note it plays.

---

## Restrictions

You **must use**:

- A **single pitch only** (choose one and never change it)
- Variation through envelope parameters:
    - attack
    - decay
    - sustain
    - release
- At least one form of interaction or time-based change
- Tone.js for sound synthesis

You **may not use**:

- Multiple pitches or melodies
- Rhythm patterns or sequenced timing
- Effects (reverb, delay, filters)
- Randomness applied to pitch
- Pre-recorded audio samples

If your sketch "sounds musical," you have probably violated the constraint.

---

## Suggested System Prompts (Choose One or Invent Your Own)

- **Breath:** A sound that inhales (slow attack) and exhales (long release). Can you make it feel like breathing?
- **Strike vs. Bow:** Create two versions of the same note—one that feels percussive (short attack, no sustain) and one that feels sustained (slow attack, high sustain).
- **Emotional Arc:** Using only envelope, make a sound that transitions from anxious (sharp, quick) to calm (soft, slow).
- **Mouse as Sculptor:** Map mouse position to envelope parameters. Horizontal controls attack, vertical controls release.
- **Fade Study:** A sound that exists only in its release—nearly instant attack, but a release so long the sound becomes a presence.

---

## Starter Template

```js
let synth;
let currentEnvelope = {
  attack: 0.1,
  decay: 0.2,
  sustain: 0.5,
  release: 0.8
};

const PITCH = "C4"; // ONE pitch — never change this
const NOTE_LENGTH = 1.0; // seconds from note-on to note-off (the drawing uses it too)

function setup() {
  createCanvas(400, 400);

  // Tone.js synth with envelope control
  synth = new Tone.Synth({
    oscillator: { type: "sine" },
    envelope: currentEnvelope
  }).toDestination();

  textAlign(CENTER, CENTER);
  textSize(14);
}

function draw() {
  background(30);

  // Visualize current envelope shape
  drawEnvelopeShape();

  // Display current values
  fill(255);
  text("Click to trigger sound", width/2, 30);
  text(`Attack: ${currentEnvelope.attack.toFixed(2)}`, width/2, height - 80);
  text(`Decay: ${currentEnvelope.decay.toFixed(2)}`, width/2, height - 60);
  text(`Sustain: ${currentEnvelope.sustain.toFixed(2)}`, width/2, height - 40);
  text(`Release: ${currentEnvelope.release.toFixed(2)}`, width/2, height - 20);
}

function drawEnvelopeShape() {
  // A straight-line sketch of the ADSR shape. It uses the same numbers the
  // synth uses, NOTE_LENGTH included, so what you see is what you hear.
  let startX = 50;
  let endX = width - 50;
  let baseY = height / 2 + 50;   // level 0: silence
  let peakY = height / 2 - 50;   // level 1: full volume

  stroke(100, 200, 255);
  strokeWeight(2);
  noFill();

  let a = currentEnvelope.attack;
  let d = currentEnvelope.decay;
  let s = currentEnvelope.sustain;
  let r = currentEnvelope.release;

  let total = NOTE_LENGTH + r;   // note-on until the sound is gone
  let timeToX = (t) => startX + (t / total) * (endX - startX);
  let levelToY = (level) => baseY - level * (baseY - peakY);

  let levelAtNoteOff;

  beginShape();
  vertex(timeToX(0), levelToY(0));                 // note-on, from silence
  if (a >= NOTE_LENGTH) {
    // Note-off arrives during the attack: the peak is never reached
    levelAtNoteOff = NOTE_LENGTH / a;
  } else {
    vertex(timeToX(a), levelToY(1));               // attack to the peak
    if (a + d >= NOTE_LENGTH) {
      // Note-off arrives during the decay
      levelAtNoteOff = 1 - (1 - s) * (NOTE_LENGTH - a) / d;
    } else {
      vertex(timeToX(a + d), levelToY(s));         // decay to the sustain level
      levelAtNoteOff = s;                          // hold it until note-off
    }
  }
  vertex(timeToX(NOTE_LENGTH), levelToY(levelAtNoteOff)); // note-off
  vertex(timeToX(NOTE_LENGTH + r), levelToY(0));          // release to silence
  endShape();
}

async function mousePressed() {
  // Browsers keep audio locked until a click. Tone.start() unlocks it, and
  // `await` waits until that has finished, so the first note isn't lost.
  await Tone.start();

  // Update synth envelope before playing
  synth.envelope.attack = currentEnvelope.attack;
  synth.envelope.decay = currentEnvelope.decay;
  synth.envelope.sustain = currentEnvelope.sustain;
  synth.envelope.release = currentEnvelope.release;

  // Trigger the ONE note, held for the same NOTE_LENGTH the drawing shows
  synth.triggerAttackRelease(PITCH, NOTE_LENGTH);
}

function mouseMoved() {
  // Example: map mouse to envelope parameters
  // Modify this to explore different mappings

  currentEnvelope.attack = map(mouseX, 0, width, 0.01, 1.5);
  currentEnvelope.release = map(mouseY, 0, height, 0.1, 3.0);
}
```

---

## Reflection (3–5 Sentences)

Answer briefly:

1. What did restricting pitch remove from your decision-making?
2. Which envelope parameter had the most dramatic effect on how the sound *felt*?
3. Did the constraint make sound design feel more limited or more focused? Why?

---

## What This Lab Prepares You For

Next, in **LAB 9 — Rhythm Without Notes**, you will shift focus from:

- **envelope shape**
- to **temporal pattern**

You will discover that rhythm is a system of time, not a sequence of melodies. Together, these labs build toward **PROJECT 5 — Generative Sound / Sonified System**, where you will combine envelope, rhythm, and interaction into a coherent sonic system.

---

## Technical Notes

**Browser Audio Requirement:** Browsers require a user gesture (click, key press) before audio can play. The starter template handles this with `await Tone.start()` in `mousePressed()`: unlocking audio takes a moment, so the function waits for it (that is why it is marked `async`) before playing.

**Including Tone.js:** Add this line to your `index.html`, in the `<head>`, right under the p5.js line. It has to come before `sketch.js`, or the console says `Tone is not defined`:

```html
<script src="https://unpkg.com/tone@15.1.22/build/Tone.js"></script>
```

---

*End of LAB 8*
