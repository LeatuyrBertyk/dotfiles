---
name: hcmus-report-workflow
description: Standardizes HCMUS coursework structure in hcmus-docs, rapidly synthesizes lecture notes from Google Drive slides and Notion weekly notes into <course-name>/lecture-notes/main.md, exports Markdown/LaTeX/Typst to PDF, syncs PDFs to Google Drive via rclone, keeps heavy binaries out of Git, and updates Notion Weekly Notes / Tasks via MCP. Use when initializing a course project, synthesizing slides and notes, compiling a report, or finalizing and submitting deliverables.
---

# HCMUS Academic Notes & Report Workflow

Follow these conventions strictly to minimize round-trips and keep **GitHub (`hcmus-docs`)**, **Google Drive (`gdrive:hcmus-docs`)**, and **Notion (`hcmus-docs`)** synchronized 1:1.

## 1. Fixed IDs & 1:1 Naming Rule (Zero-Search Convention)

- **1:1 Course Slug Rule**: The `<course-name>` slug is identical across all three systems:
  - Local GitHub repo: `/home/leatuyrbertyk/Documents/hcmus-docs/<course-name>/`
  - Google Drive: `gdrive:hcmus-docs/<course-name>/`
  - Notion `Courses` database: property `Slug = "<course-name>"`
- **Never scan Drive root, GitHub siblings, or Notion workspace** when `<course-name>` is known. Only run `rclone lsd gdrive:hcmus-docs` as a fallback if the exact path returns not-found.
- **Pinned Notion IDs (`LeatuyrBertyk'sWorkspace`)**:
  - Home Page (`hcmus-docs`): `44069952-5878-8010-a930-ffe2b5e05df9`
  - `Courses` data source: `collection://44069952-5878-811d-b1b5-000b56fbd8bb` (columns: `Name`, `Slug`, `Code`, `Semester`, `Status`)
  - `Weekly Notes` data source: `collection://44069952-5878-8163-a2d3-000bced0e089` (columns: `Title`, `Course`, `Course Slug` [rollup], `Week`, `Type`, `Date`, `Synced`)
  - `Tasks & Deliverables` data source: `collection://44069952-5878-8114-964c-000b2cc5183f` (columns: `Task`, `Course`, `Course Slug` [rollup], `Type`, `Due`, `Status`, `Drive Export`)
- **Git Hygiene**: **NEVER** commit raw lecture slides, textbooks, large datasets, or LaTeX build artifacts (`.aux`, `.log`, `.out`, `.toc`, `.fls`, `.fdb_latexmk`, `.synctex.gz`). Ensure they are covered by `.gitignore`.

## 2. Fast Google Drive I/O Rule (`rclone` First)

- **Always prefer `rclone`** with the preconfigured `gdrive:` remote for downloading slide folders and uploading PDFs. Avoid `gdrive` CLI for multi-file downloads because its shared OAuth quota frequently triggers `403 rateLimitExceeded`.
- Put downloaded slides and extracted `.txt` files in the conversation scratch directory (`<artifactDir>/scratch/<course-name>/`), never inside the Git working tree.

## 3. Synthesizing Lecture Notes (Google Drive Slides + Notion Weekly Notes)

When asked to synthesize or update notes for `<course-name>`, run Steps 1a and 1b **in parallel**:

### Step 1a: Bulk Pull & Extract Slides in One Command

```bash
SCRATCH="<artifactDir>/scratch/<course-name>"
mkdir -p "$SCRATCH/slides" "$SCRATCH/txt"
rclone copy "gdrive:hcmus-docs/<course-name>/slides" "$SCRATCH/slides" --transfers 4
find "$SCRATCH/slides" -type f -iname "*.pdf" -print0 | while IFS= read -r -d '' f; do
  rel="${f#$SCRATCH/slides/}"
  out="$SCRATCH/txt/${rel%.pdf}.txt"
  mkdir -p "$(dirname "$out")"
  pdftotext "$f" "$out"
done
```

In the same command, print a compact index (filename, page count, byte size, and first 2 slides' headings) so duplicate decks across versions (e.g. `ver1/` vs `ver2/`) are filtered before reading. Read only the unique/superset `.txt` files in parallel batches.

### Step 1b: Query Notion Weekly Notes (In Parallel with Step 1a)

1. Query `Courses` (`collection://44069952-5878-811d-b1b5-000b56fbd8bb`) in `rows` mode filtering `Slug = "<course-name>"` to get the course page URL/ID.
2. Query `Weekly Notes` (`collection://44069952-5878-8163-a2d3-000bced0e089`) in `rows` mode filtering `Course` contains that course page ID (and `Synced = false` when doing incremental updates), sorted by `Week` ascending.
3. Call `notion-fetch` in parallel on the returned weekly note pages to capture instructor emphasis, board examples, and open questions.

### Step 2: Author or Update `<course-name>/lecture-notes/main.md`

- Write directly to `/home/leatuyrbertyk/Documents/hcmus-docs/<course-name>/lecture-notes/main.md`.
- Merge slide foundations with the user's Notion weekly notes (explicitly integrating instructor emphasis, board examples, and resolving open questions).
- Strictly follow the `academic-markdown-authoring` skill (Pandoc/XeLaTeX-compatible spacing, `{#sec-english-slug}` headings, LaTeX math, no raw mermaid/HTML anchors, formal academic Vietnamese prose).

### Step 3: Export `lecture-notes/main.pdf`

Compile `main.md` directly to PDF with Pandoc + XeLaTeX (Vietnamese Unicode support via `DejaVu Serif`):

```bash
pandoc "<course-name>/lecture-notes/main.md" \
  -o "<course-name>/lecture-notes/main.pdf" \
  --pdf-engine=xelatex \
  -V mainfont="DejaVu Serif" \
  -V sansfont="DejaVu Sans" \
  -V monofont="DejaVu Sans Mono" \
  -V geometry:margin=1in \
  -V colorlinks=true \
  --toc
```

Verify `<course-name>/lecture-notes/main.pdf` exists and has a non-zero size (`pdfinfo`).

### Step 4: Push PDF to Google Drive & Mark Notion Notes Synced

Run in parallel:
1. Upload the compiled PDF directly to the course folder on Google Drive:
   ```bash
   rclone copy "<course-name>/lecture-notes/main.pdf" "gdrive:hcmus-docs/<course-name>/lecture-notes/"
   ```
2. For every Notion `Weekly Notes` page merged in Step 2, call `notion-update-page` (`command: "update_properties"`, `properties: {"Synced": "__YES__"}`).

## 4. Finalizing & Submitting a Course Report (`report/`)

Whenever finalizing or submitting a standalone report (LaTeX/Typst/Markdown):

### Step 1: Compile the Report

Compile into `report/main.pdf`:
- **LaTeX (`.tex`)**: `latexmk -xelatex -interaction=nonstopmode main.tex` (or `xelatex` twice for cross-references).
- **Typst (`.typ`)**: `typst compile main.typ main.pdf`.
- **Markdown (`.md`)**: Use the `pandoc --pdf-engine=xelatex` command above.

Confirm `report/main.pdf` exists with non-zero size.

### Step 2: Sync Deliverables to Google Drive via `rclone`

```bash
rclone copy report/main.pdf "gdrive:hcmus-docs/<course-name>/exports/"
```

If figures must be exported separately:

```bash
rclone copy report/figures/ "gdrive:hcmus-docs/<course-name>/exports/figures/"
```

### Step 3: Update Task Status in Notion (`Tasks & Deliverables`)

Query `collection://44069952-5878-8114-964c-000b2cc5183f` for the matching task (by `Course` / title):
1. Update `Status` to `"Done"` and `Drive Export` to `"hcmus-docs/<course-name>/exports/main.pdf"`.
2. Append a concise **Executive Summary** to the task page body containing completion date, key results, Google Drive target path, and Git commit/branch reference.
