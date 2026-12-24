#!/usr/bin/env bash
#
# build.sh — regenerate styled HTML pages from Markdown sources.
#
# The .md files are the editable source of truth; the .html files are
# generated artifacts. Edit a .md, then run:  bash build.sh
#
# To add a newly authored lab/project/sheet, add one convert line below
# with its week's swatch color (see the chart in index.html).

set -euo pipefail
cd "$(dirname "$0")"

TPL=assets/assignment_template.html

convert () {
  local in="$1" accent="$2" title="$3" section="$4" deck="${5:-}" deckurl="${6:-}"
  if [ ! -f "$in" ]; then
    echo "skip (not yet authored): $in"
    return
  fi
  local out="${in%.md}.html"
  local deckargs=()
  if [ -n "$deckurl" ]; then
    deckargs=(-V deck="$deck" -V deckurl="$deckurl")
  fi
  pandoc "$in" -f gfm -o "$out" --template="$TPL" \
    -V accent="$accent" -V title="$title" -V section="$section" ${deckargs[@]+"${deckargs[@]}"}
  echo "ok -> $out"
}

# ---- Labs (accent = week swatch color) ----
# A 5th/6th arg cross-links a related deck (title, path) into the page header.
convert labs/lab_00_structure_surface.md     "#c1352b" "LAB 0 — Structure & Surface as Systems" "Labs" \
        "Publishing as Part of the System" "slide_decks/deployment/index.html"
convert labs/lab_01_rule_without_random.md   "#2f4b9b" "LAB 1 — Rule Without Random"            "Labs"
convert labs/lab_02_random_without_design.md "#f2c12e" "LAB 2 — Random Without Design"          "Labs"
convert labs/lab_03_controlled_randomness.md "#3f8a4f" "LAB 3 — Controlled Randomness"          "Labs"
convert labs/lab_04_one_hue_world.md         "#6b4a9e" "LAB 4 — One-Hue World"                  "Labs"
convert labs/lab_05_palette_as_prison.md     "#6b4a9e" "LAB 5 — Palette as Prison"              "Labs"
convert labs/lab_06_text_as_object.md        "#2f8f86" "LAB 6 — Text as Object"                 "Labs"
convert labs/lab_07_prompt_as_material.md    "#2f8f86" "LAB 7 — Prompt as Material"             "Labs" \
        "The Sublime & Discovery" "slide_decks/the_sublime/index.html"
convert labs/lab_08_envelope_only.md         "#a8408b" "LAB 8 — Envelope Only"                  "Labs"
convert labs/lab_09_rhythm_without_notes.md   "#a8408b" "LAB 9 — Rhythm Without Notes"           "Labs"
convert labs/lab_10_mapping_without_message.md "#4aa8c4" "LAB 10 — Mapping Without Message"      "Labs"
convert labs/lab_11_three_mappings.md         "#4aa8c4" "LAB 11 — Three Mappings, Same Data"     "Labs"
convert labs/lab_12_system_identity_translation.md "#8a5a3c" "LAB 12 — System Identity Translation" "Labs"
convert labs/lab_13_failure_harvest.md        "#8a5a3c" "LAB 13 — Failure Harvest"               "Labs"

# ---- Projects ----
convert projects/project_01_system_based_shape_self_portrait.md "#2f4b9b" "PROJECT 1 — System-Based Shape Self-Portrait" "Projects" \
        "Discovery over Expression" "slide_decks/discovery_over_expression/index.html"
convert projects/project_02_generative_visual_study.md          "#3f8a4f" "PROJECT 2 — Generative Visual Study"          "Projects"
convert projects/project_03_algorithmic_color_composition.md    "#e0792e" "PROJECT 3 — Algorithmic Color Composition"    "Projects"
convert projects/project_04_animated_interactive_concrete_poem.md "#d56a8f" "PROJECT 4 — Animated & Interactive Concrete Poem" "Projects"
convert projects/project_05_generative_sound_system.md "#a8408b" "PROJECT 5 — Generative Sound / Sonified System" "Projects"
convert projects/project_06_data_driven_system.md      "#4aa8c4" "PROJECT 6 — Data-Driven Expressive System"      "Projects"
convert projects/project_07_final_expressive_generative_system.md "#7a3b5c" "FINAL PROJECT — Expressive Generative System" "Projects"
convert projects/final_portfolio.md "#7a3b5c" "FINAL PORTFOLIO — Published Work & Self-Evaluation" "Projects"

# ---- Theory sheets (accent = nearest related mode color) ----
convert theory_sheets/generative_art_cheatsheet.md    "#3f8a4f" "Generative Art — Cheat Sheet"      "Theory Sheets"
convert theory_sheets/color_theory_cheatsheet.md      "#6b4a9e" "Color Theory — Cheat Sheet"        "Theory Sheets"
convert theory_sheets/drawing_theory_cheatsheet.md    "#e0792e" "Drawing Theory — Cheat Sheet"      "Theory Sheets"
convert theory_sheets/interactive_poetry_cheatsheet.md "#2f8f86" "Interactive Poetry — Cheat Sheet" "Theory Sheets"
convert theory_sheets/sound_design_cheatsheet.md      "#a8408b" "Sound Design — Cheat Sheet"        "Theory Sheets"
convert theory_sheets/html_css_cheatsheet.md         "#c1352b" "HTML & CSS — Cheat Sheet"          "Theory Sheets"
convert theory_sheets/js_for_python_cheatsheet.md    "#2f4b9b" "JavaScript for Python Programmers — Cheat Sheet" "Theory Sheets"
convert theory_sheets/time_transform_cheatsheet.md   "#2f4b9b" "Time & Transformation — Cheat Sheet" "Theory Sheets"

# ---- Course policy ----
convert context/syllabus.md "#c1352b" "DCDA 30833 — Syllabus" "Syllabus"
convert context/collaboration.md "#2f8f86" "Collaboration in Computer Art" "Course Reading"
convert context/ai_policy.md "#2f8f86" "AI in This Course — Policy & Practice" "Course Policy"

# ---- Course information & readings (linked from the home page and syllabus) ----
# Instructor-only context files (semester_schedule, labs_and_projects,
# examples_policy, repo_setup_instructor, build_status) are deliberately not built.
convert context/student_calendar.md        "#c1352b" "Course Schedule"                      "Course Info"
convert context/github_classroom_structure.md "#c1352b" "Student Repos & Deployment"        "Course Info"
convert context/working_from_examples.md   "#2f8f86" "Working from Examples"                "Course Policy"
convert context/theory_foundations.md      "#2f8f86" "Theory Foundations"                   "Course Reading"
convert context/the_sublime_and_discovery.md "#2f8f86" "The Sublime and Discovery"          "Course Reading"
convert readings/bibliography.md           "#2f8f86" "Bibliography & Reading List"          "Course Reading"
convert readings/viewings_readings.md      "#2f8f86" "Viewings & Readings Packet"           "Course Reading"

echo "Done."
