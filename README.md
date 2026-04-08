# doccraft

A suite of [Cortex Code](https://docs.snowflake.com/en/user-guide/cortex-code/cortex-code) skills that generate branded documentation artifacts — architecture diagrams, data flow visualizations, slide decks, reports, and runbooks — using your own colors, fonts, and logo.

All output is self-contained HTML (or Marp Markdown for slides) that opens in any browser, prints cleanly to PDF, and works completely offline.

---

## Skills

| Skill | What it generates | Trigger phrase |
|---|---|---|
| `doccraft-brand` | Brand profile — **run this first** | `"set up my brand"` |
| `doccraft-architecture` | Interactive SVG architecture diagrams | `"draw architecture"` |
| `doccraft-dataflow` | Data pipeline / flow visualizations | `"show data flow"` |
| `doccraft-presentation` | Branded slide decks via Marp (HTML/PDF) | `"build a presentation"` |
| `doccraft-report` | Executive summaries, white papers, technical guides | `"create a report"` |
| `doccraft-runbook` | SOPs, deployment guides, incident response runbooks | `"write a runbook"` |

---

## Prerequisites

- **Snowflake Cortex Code** — [install guide](https://docs.snowflake.com/en/user-guide/cortex-code/cortex-code)
- **Node.js** (only required for `doccraft-presentation`) — [nodejs.org](https://nodejs.org)

---

## Installation

```bash
git clone https://github.com/sfc-gh-bhill/doccraft.git
cd doccraft
chmod +x install.sh
./install.sh
```

The installer copies each skill into `~/.snowflake/cortex/skills/`. If a skill already exists it is backed up before being overwritten.

---

## Updating

Pull the latest changes and re-run the installer:

```bash
git pull
./install.sh
```

---

## Usage

### Step 1 — Set up your brand (required once)

Open Cortex Code and say:

```
set up my brand
```

You will be prompted for your company name, colors (hex), font, logo path (optional), style preset, footer text, and a default output directory. The profile is saved to `~/.doccraft/brand.md` and read automatically by every other skill.

### Step 2 — Generate documents

Once your brand is configured, use natural language to trigger any skill:

```
draw my architecture
```
```
show the data flow for my ingestion pipeline
```
```
build a presentation for the quarterly review
```
```
create an executive summary report
```
```
write a deployment runbook for the API service
```

Each skill walks you through a short intake form, confirms the structure with you, then generates a fully-branded HTML file and opens it in your browser.

---

## Skill Details

### doccraft-brand

Saves a brand profile to `~/.doccraft/brand.md`. Every other skill reads this file before generating anything — ensuring consistent colors, fonts, and footer text across all output.

**Trigger:** `"set up my brand"` · `"configure brand"` · `"update brand"` · `"change brand colors"`

---

### doccraft-architecture

Generates interactive, exportable HTML/SVG architecture diagrams. Supports any technology stack. When Snowflake objects are present, the skill surfaces Snowflake-forward recommendations (Dynamic Tables, Cortex AI, Semantic Views, etc.).

**Features:** zoom/pan, click-to-inspect node sidebar, SVG export, keyboard shortcuts.  
**Trigger:** `"draw architecture"` · `"diagram my system"` · `"visualize"` · `"map out my architecture"`

---

### doccraft-dataflow

Generates interactive data pipeline and flow diagrams as HTML/SVG. Supports swimlane (per-system lanes), linear (stage-by-stage), and layered (Bronze/Silver/Gold) layouts.

**Features:** zoom/pan, hover-to-highlight connections, cross-lane bezier curves.  
**Trigger:** `"show data flow"` · `"pipeline diagram"` · `"ETL diagram"` · `"visualize my pipeline"`

---

### doccraft-presentation

Builds branded slide decks using [Marp](https://marp.app) (Markdown → HTML/PDF). Applies your brand colors and fonts automatically. Supports title slides, agenda slides, section dividers, callout boxes, and tables.

**Requires:** Node.js (for Marp compilation via `npx`).  
**Trigger:** `"build a presentation"` · `"create slides"` · `"make a deck"`

---

### doccraft-report

Generates polished, self-contained HTML reports. Four document types:

- `executive-summary` — 1–2 pages, BLUF format, key metrics
- `technical-guide` — multi-section, code blocks, tables
- `white-paper` — narrative, research-style, detailed sections
- `one-pager` — single dense page, leave-behind format

**Features:** Save as PDF button, print-optimized CSS, metric cards, alternating section backgrounds.  
**Trigger:** `"create a report"` · `"write a report"` · `"executive summary"` · `"white paper"`

---

### doccraft-runbook

Generates structured HTML runbooks with interactive step checkboxes, a live progress bar, command copy buttons, and rollback sections. Four runbook types:

- `deployment` — pre-deploy checklist, deploy steps, smoke tests, rollback
- `sop` — standard operating procedure for recurring tasks
- `incident-response` — detection, triage, escalation, resolution
- `change-control` — change request, approval gate, implementation, rollback

**Features:** collapsible steps, print-to-PDF, contacts & escalation table.  
**Trigger:** `"write a runbook"` · `"create a runbook"` · `"deployment guide"` · `"incident response"`

---

## Style Presets

All skills support three style presets configured in your brand profile:

| Preset | Description |
|---|---|
| `minimal` | Clean, whitespace-heavy, minimal decoration |
| `corporate` | Structured, professional, clear visual hierarchy |
| `bold` | Dark backgrounds, strong color, high contrast |

---

## File Structure

```
doccraft/
├── install.sh                    # One-command installer
├── .gitignore
├── README.md
└── skills/
    ├── doccraft-brand/
    │   └── SKILL.md
    ├── doccraft-architecture/
    │   └── SKILL.md
    ├── doccraft-dataflow/
    │   └── SKILL.md
    ├── doccraft-presentation/
    │   └── SKILL.md
    ├── doccraft-report/
    │   └── SKILL.md
    └── doccraft-runbook/
        └── SKILL.md
```

Skills are installed to `~/.snowflake/cortex/skills/` at install time. Your brand profile (`~/.doccraft/brand.md`) and all generated documents are local to your machine and not included in this repository.

---

## License

MIT


---

## Disclaimer

This project was created by Braedon Hill as a personal/educational/demonstration exercise.
It is **not** official Snowflake documentation or software and is **not** reviewed,
endorsed, or supported by Snowflake Inc.

Provided "AS IS" — see [DISCLAIMER.md](./DISCLAIMER.md) for full details.

![License](https://img.shields.io/badge/License-Apache%202.0-blue.svg)
