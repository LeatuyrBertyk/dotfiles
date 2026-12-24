---
name: hcmus-report-workflow
description: Standardizes academic project structure, keeps heavy PDFs out of Git, compiles LaTeX/Typst reports, syncs final PDFs to Google Drive via rclone, and updates task status in Notion via MCP. Use when initializing a course project, writing/compiling a report, or finalizing and submitting deliverables.
---

# Academic Report & Delivery Workflow

Follow these conventions and steps strictly when working on university coursework, lab reports, or research projects in this repository.

## 1. Repository Structure & Git Hygiene
- **`src/`**: All source code, scripts, and experiments.
- **`report/`**: Report source files (`.tex`, `.typ`, `.qmd`, `.md`) and bibliography files.
- **`report/figures/`**: Generated plots, diagrams, and images referenced by the report.
- **Strict Git Rule**: **NEVER** commit heavy `.pdf` files, textbooks, lecture slides, raw datasets, or intermediate build artifacts (`.aux`, `.log`, `.out`, `.toc`, `.fls`, `.fdb_latexmk`, `.synctex.gz`). Ensure these are listed in `.gitignore`.

## 2. Finalizing & Submitting a Report
Whenever the user indicates the report is ready to compile, finalize, or submit, execute the following steps in order:

### Step 1: Compile the Report
Navigate to or target `report/` and compile the main source file into `report/main.pdf`:
- **If LaTeX (`.tex`)**: Run `xelatex` (preferred for Vietnamese Unicode support) or `latexmk -xelatex -interaction=nonstopmode main.tex` (twice if needed for cross-references/bibliography).
- **If Typst (`.typ`)**: Run `typst compile main.typ main.pdf`.
- Confirm `report/main.pdf` exists and has a non-zero file size before proceeding.

### Step 2: Sync Deliverables to Google Drive via `rclone`
Replace `<CourseName>` with the exact course folder name (ask the user if unknown or infer from the repository name/context):

```bash
rclone copy report/main.pdf "gdrive:hcmus-docs/<CourseName>/exports/"
```

If figures also need to be exported separately, run:

```bash
rclone copy report/figures/ "gdrive:hcmus-docs/<CourseName>/exports/figures/"
```

Verify the command succeeds without errors before moving to Step 3.

### Step 3: Update Task Status in Notion (via Notion MCP)
Use the connected Notion MCP tools to:
1. Locate the corresponding project/task page in the user's Notion database.
2. Update its status property to **`Done`**.
3. Append or update the page content with a concise **Executive Summary** containing:
   - Completion date.
   - Main objective and key results/metrics achieved.
   - Target Google Drive path (`hcmus-docs/<CourseName>/exports/main.pdf`).
   - Current Git branch/tag or commit reference.
