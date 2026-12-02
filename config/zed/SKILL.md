---
name: academic-markdown-authoring
description: Enforce strict Pandoc/XeLaTeX-compatible Markdown formatting alongside formal academic prose, English slug cross-references, externalized diagram assets, and rigorous theorem-proof structure. Use whenever drafting, editing, or explaining technical, mathematical, or scientific content in .md files.
---

# Academic Markdown Authoring & Rigor

When writing or editing academic Markdown documents, strictly enforce both **formatting hygiene** and **logical rigor**:

## 1. Structural & Block Spacing
- Always insert **one blank line** before and after any bulleted list (`-`, `*`), numbered list (`1.`), blockquote (`>`), fenced code block, display math block (`$$`), or table. Never attach a list directly below a paragraph without an empty line.
- Use ATX-style headings (`#`, `##`, `###`) with a single space after `#`, preceded and followed by a blank line.
- **English-only cross-reference slugs:** Always assign concise, lowercase English kebab-case IDs to headings using `{#sec-english-slug}` (e.g., `## Chương 1: Giới thiệu {#sec-introduction}`, NOT `{#chuong1-gioi-thieu}`). Reference them via `[Section Title](#sec-introduction)` or `@sec-introduction`. Never use raw HTML `<a id="...">` or `<a name="...">` tags.

## 2. Diagrams & External Image Assets
- **No raw diagram code in Markdown:** Never embed raw ` ```mermaid `, PlantUML, or ASCII-art blocks directly inside `.md` files.
- **Render to `assets/`:** Whenever a diagram, flowchart, or architecture figure is needed, write the diagram source to a temporary file, compile/render it to a high-resolution image (`.png` or `.svg`, e.g., via `mmdc` / Mermaid CLI, Graphviz `dot`, or a Python plotting script), and delete the temporary source file unless requested otherwise.
- **Directory management:** Save all generated images inside an `assets/` directory relative to the Markdown file. If `assets/` does not exist, create it automatically before generating the image.
- Embed the rendered image using standard Markdown syntax surrounded by blank lines: `![Concise descriptive caption](assets/diagram-name.png)`.

## 3. Typography & Language Restraint
- **No indiscriminate bolding:** Never bold random phrases, full sentences, or entire bullet lead-ins merely for visual emphasis. Reserve `**bold**` strictly for formal definitions on first introduction and theorem/lemma labels.
- **No inline English parenthetical glosses:** When writing in Vietnamese (or another primary language), do not insert parenthetical English translations after standard technical terms (e.g., write "hàm sinh", NOT "hàm sinh (generating function)"). Use the original foreign term directly only when no standard translation exists.
- **Economy of words:** Write in an objective, precise register. Eliminate colloquialisms, hedging filler, dramatic adjectives ("cực kỳ quan trọng", "vô cùng thú vị"), decorative emojis, filler horizontal rules (`---`), and conversational meta-transitions ("Dưới đây là...", "Tóm lại...").

## 4. Mathematical Notation
- Use `$ ... $` for inline math with no spaces immediately inside the dollar signs (`$x^2 + y^2$`, not `$ x^2 + y^2 $`).
- Use `$$ ... $$` on standalone lines (surrounded by blank lines) for display equations.
- Use standard LaTeX environments (`\begin{aligned}`, `\begin{cases}`, `\begin{pmatrix}`) inside `$$ ... $$` rather than raw Unicode math symbols (`→`, `≤`, `∈`, `∑`).

## 5. Logical & Theorem-Proof Architecture
- State definitions, assumptions, domain constraints, and boundary conditions explicitly before invoking them in an argument.
- Keep each paragraph focused on a single logical step or claim.
- Clearly delineate **Định nghĩa**, **Bổ đề**, **Định lý**, **Hệ quả**, and **Chứng minh** using bold lead-ins or Pandoc fenced divs (`::: {.theorem #thm-name}`).
- State the proof strategy upfront if non-trivial (e.g., quy nạp theo $n$, phản chứng, đếm bằng hai cách), justify every non-obvious step by referencing the exact hypothesis or equation label, and end proofs cleanly without conversational sign-offs.