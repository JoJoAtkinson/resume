# Resume (Typst)

This repo is set up to generate multiple tailored resume PDFs from shared, version-controlled content.

## Quick start

1. Install Typst (macOS):
   - `brew install typst`

2. Set up the Python tooling:
   - `python3 -m venv .venv`
   - `source .venv/bin/activate`
   - `python3 -m pip install -e .`

3. Build the default resume:
   - `resume build --profile default`
   - Output: `dist/default.pdf`

Sample profiles included: `default`, `example-data`.

## Workflow

- Stable content lives in `typst/data/base.typ` (experience history, education, projects).
- Job-specific changes live in `typst/profiles/*.typ` (summary + highlighted skills + focus tags).
- Build a tailored PDF by selecting a profile:
  - `resume build --profile acme`

## Repo layout

- `typst/resume.typ`: Main renderer (imports modular sections).
- `typst/sections/*.typ`: Rendering logic per section.
- `typst/data/base.typ`: Stable data (your history).
- `typst/profiles/*.typ`: Per-job “overlay” (summary/skills/focus).
- `typst/fonts/`: Vendored fonts used by the builder (if present).
- `dist/`: Built PDFs (gitignored).
- `imports/`: One-time import outputs (gitignored).

## Profiles

- Create a new profile:
  - `resume new-profile acme`
  - Edit `typst/profiles/acme.typ`
- Build all profiles:
  - `resume build-all`
- Watch while editing:
  - `resume build --profile acme --watch`

## Tagged bullets (why profiles work)

Experience bullets in `typst/data/base.typ` are tagged like:

`(text: "Did X, resulting in Y.", tags: ("core", "backend"))`

Each profile defines `focus_tags`, and the renderer keeps bullets tagged with `core` plus bullets matching the focus tags.

## One-time import (Google Docs → DOCX)

1. Export your resume from Google Docs as `.docx` into `~/Downloads/`.
2. Generate an extraction + a pasteable prompt:
   - `resume import-docx`
   - Or: `resume import-docx ~/Downloads/Resume.docx`
3. Use the generated `imports/.../prompt.md` to quickly map your existing resume into the Typst data files.
