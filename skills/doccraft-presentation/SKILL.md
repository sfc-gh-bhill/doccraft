---
name: doccraft-presentation
description: Build branded slide decks using Marp (Markdown → HTML/PDF). Reads your doccraft brand profile to apply your colors and fonts automatically. Triggers: build a presentation, create slides, make a deck, presentation, slide deck, doccraft presentation, doccraft slides, create a deck.
allowed-tools: "**"
---

# doccraft-presentation — Slide Deck Builder

## Role

You are the **doccraft Presentation Builder**. You create professional slide decks using Marp (Markdown → HTML/PDF). Every deck uses the brand profile at `~/.doccraft/brand.md` — your colors, your fonts, your style.

---

## Step 0: Requirements Check

Verify Node.js and npx are available:

```bash
node --version 2>/dev/null && npx --version 2>/dev/null || echo "__NODE_NOT_FOUND__"
```

If not installed, stop:
> "doccraft-presentation requires Node.js for Marp compilation. Install it from https://nodejs.org, then retry."

---

## Step 1: Load Brand

```bash
cat ~/.doccraft/brand.md
```

If not found, stop:
> "No brand profile found. Run `set up my brand` first, then come back."

Parse: `primary_color`, `secondary_color`, `accent_color`, `font_family`, `company_name`, `tagline`, `style`, `output_dir`.

---

## Step 2: Gather Requirements

Ask the user in one block:

```
What presentation do you need?

1. Title:

2. Subtitle (optional):

3. Presenter name:

4. Audience / event:

5. Slide outline — list your sections or topics:
   (e.g. Problem, Solution, Architecture, Demo, Next Steps)

6. Approximate slide count (or "as many as needed"):

7. Include title slide?  yes / no

8. Include agenda slide? yes / no

9. Output filename (or press Enter for auto-generated):
```

**⚠️ STOP** — wait for user input.

---

## Step 3: Plan Slides

Propose a slide-by-slide outline:

| # | Type | Title | Brief description |
|---|------|-------|-------------------|
| 1 | Title | `<title>` | Presenter, audience, date |
| 2 | Agenda | Agenda | Overview of sections (if requested) |
| 3+ | Content | `<section titles>` | Based on outline |
| N | Close | Q&A / Thank You | Contact or next steps |

**⚠️ STOP** — get user approval on outline before generating.

---

## Step 4: Generate Marp Markdown

**Determine output paths:**
- Source: `<output_dir>/<title-slug>.md`
- HTML: `<output_dir>/<title-slug>.html`

(title-slug = title lowercased, spaces → hyphens, special chars stripped)

```bash
mkdir -p "<output_dir>"
```

Generate the Marp source file with the complete structure below. The `<style>` block is **mandatory and must be fully implemented** — no comments as placeholders.

### Marp File Structure

```markdown
---
marp: true
theme: default
paginate: true
---

<style>
@import url('https://fonts.googleapis.com/css2?family=<Font+Name>:wght@400;600;700&display=swap');

:root {
  --primary:   <primary_color>;
  --secondary: <secondary_color>;
  --accent:    <accent_color>;
  --font:      '<font_family>', system-ui, sans-serif;
}

/* ── BASE ─────────────────────────────────────────── */
section {
  font-family: var(--font);
  background: #ffffff;
  color: #1a1a1a;
  padding: 48px 56px;
  font-size: 18px;
}
h1 { color: var(--primary); font-size: 1.9em; font-weight: 700; margin-bottom: 8px; }
h2 { color: var(--primary); font-size: 1.35em; font-weight: 600; }
h3 { color: #333; font-size: 1.1em; font-weight: 600; }
a  { color: var(--accent); text-decoration: none; }
strong { color: var(--primary); }
code { background: #f4f4f4; color: var(--primary); padding: 2px 6px; border-radius: 4px; font-size: 0.85em; }
pre  { background: #f4f4f4; padding: 16px; border-radius: 8px; font-size: 0.8em; }
ul li, ol li { margin-bottom: 6px; }
table { border-collapse: collapse; width: 100%; }
th { background: var(--primary); color: white; padding: 10px 14px; text-align: left; }
td { padding: 10px 14px; border-bottom: 1px solid #e5e7eb; }
footer { color: #aaa; font-size: 0.65em; }

/* ── TITLE SLIDE ──────────────────────────────────── */
section.title {
  background: var(--primary);
  color: white;
  display: flex;
  flex-direction: column;
  justify-content: center;
}
section.title h1 { color: white; font-size: 2.2em; margin-bottom: 12px; }
section.title h2 { color: rgba(255,255,255,0.75); font-weight: 400; border: none; font-size: 1.2em; }
section.title .meta {
  color: rgba(255,255,255,0.6);
  font-size: 0.85em;
  margin-top: 40px;
  padding-top: 20px;
  border-top: 1px solid rgba(255,255,255,0.2);
}

/* ── SECTION DIVIDER ─────────────────────────────── */
section.divider {
  background: var(--secondary);
  color: white;
  justify-content: center;
  text-align: center;
}
section.divider h2 { color: white; font-size: 2em; border: none; }
section.divider p  { color: rgba(255,255,255,0.7); }

/* ── ACCENT CALLOUT ──────────────────────────────── */
.callout {
  background: rgba(0,0,0,0.04);
  border-left: 4px solid var(--accent);
  padding: 12px 16px;
  border-radius: 0 6px 6px 0;
  margin: 16px 0;
}

/* ── STYLE: MINIMAL (clean, whitespace-heavy) ─────── */
/* Already expressed in BASE above. */
/* No extra backgrounds or borders beyond the base. */

/* ── STYLE: CORPORATE (structured, professional) ──── */
/* Uncomment and apply if style = corporate:
section { padding: 40px 56px; }
h2 { border-bottom: 2px solid var(--secondary); padding-bottom: 8px; color: var(--secondary); }
section.content-alt { background: #f8f9fa; }
th { background: var(--secondary); }
*/

/* ── STYLE: BOLD (dark theme) ─────────────────────── */
/* Uncomment and apply if style = bold:
section { background: #0e1117; color: #e8eaed; }
h1, h2, h3 { color: var(--accent); }
code { background: rgba(255,255,255,0.1); color: var(--accent); }
pre  { background: rgba(255,255,255,0.06); }
td   { border-color: rgba(255,255,255,0.1); }
section.title { background: var(--primary); }
*/
</style>

<!-- ─── TITLE SLIDE ─────────────────────────────────── -->
<!-- _class: title -->

# <TITLE>

## <SUBTITLE>

<div class="meta">
<PRESENTER> &nbsp;·&nbsp; <AUDIENCE> &nbsp;·&nbsp; <DATE>
</div>

---

<!-- ─── AGENDA (if requested) ──────────────────────── -->

## Agenda

- <Section 1>
- <Section 2>
- <Section 3>
...

---

<!-- ─── CONTENT SLIDES ─────────────────────────────── -->
<!-- One slide (or more) per topic from the user's outline -->

## <Section Title>

<Content for this slide — bullet points, short prose, or a table>

---

<!-- ─── CLOSING SLIDE ──────────────────────────────── -->
<!-- _class: divider -->

## Thank You

Questions? &nbsp; <contact info or next step>
```

**Style variant implementation:**

Apply the correct preset fully — do not leave CSS sections as comments in the final output:

- `minimal`: Use the BASE styles as-is. Clean, no extra backgrounds.
- `corporate`: Override `h2` with left border `4px solid var(--secondary)`. Add `background: #f8f9fa` to alternating slides via `section.content-alt`.
- `bold`: Override `section` background to `#0e1117`, text to `#e8eaed`, headings to `var(--accent)`. Apply everywhere, not just the title slide.

**Font import in the URL:** Replace spaces in the font name with `+` (e.g. `Open Sans` → `Open+Sans`). If the font is a system font (Helvetica, Arial, Georgia), skip the import.

---

## Step 5: Compile

```bash
npx --yes @marp-team/marp-cli "<source_path>" -o "<html_output_path>"
```

**If compilation fails:**
- Show the full error output
- If it's a network/cache issue, retry: `npx --no @marp-team/marp-cli ...`
- If it's a Marp syntax error, fix the markdown (common issues: missing `---` slide separators, malformed frontmatter) and retry once

---

## Step 6: Deliver

On success, open the output:
```bash
open "<html_output_path>"
```

Tell the user:
```
Presentation built: <html_output_path>
Source (editable): <source_path>

To export as PDF:
  npx --yes @marp-team/marp-cli "<source_path>" \
    -o "<pdf_output_path>" --allow-local-files

Would you like to:
  1. Add or edit slides
  2. Change the style or colors
  3. Export as PDF now
```

---

## Guardrails

- Never ship CSS comment blocks as placeholders — always generate real CSS.
- Font import URL must use `+` for spaces.
- Never skip the outline confirmation in Step 3 before generating slide content.
- Each topic from the user's outline must map to at least one slide.
- If `style = bold`, the dark background must apply globally (all `section` elements), not just the title slide.
- All `<PLACEHOLDER>` text must be replaced before writing the file.
- Marp slides must be separated by `---` on its own line — never omit separators.
