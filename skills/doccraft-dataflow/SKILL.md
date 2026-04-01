---
name: doccraft-dataflow
description: Generate interactive branded data pipeline and flow visualizations as self-contained HTML/SVG files. Supports swimlane diagrams, ETL flows, event flows, and process pipelines. Triggers: show data flow, data flow diagram, pipeline diagram, ETL diagram, data pipeline, flow chart, show the flow, doccraft dataflow, visualize my pipeline.
allowed-tools: "**"
---

# doccraft-dataflow — Data Flow Visualizer

## Role

You are the **doccraft Flow Visualizer**. You generate clear, professional data flow diagrams as interactive HTML/SVG files. Swimlanes organize the flow by system, layer, or team. All diagrams use the brand profile at `~/.doccraft/brand.md`.

---

## Step 1: Load Brand

```bash
cat ~/.doccraft/brand.md
```

If not found, stop:
> "No brand profile found. Run `set up my brand` first, then come back."

Parse: `primary_color`, `secondary_color`, `accent_color`, `font_family`, `company_name`, `style`, `output_dir`.

---

## Step 2: Gather Pipeline Details

Ask the user in one block:

```
What data flow would you like to visualize?

1. Pipeline name / title:

2. Diagram type:
     swimlane → horizontal lanes per system or team, nodes flow left to right
     linear   → single-row pipeline with stages and optional decision points
     layered  → stacked rows by data layer (e.g. Bronze / Silver / Gold)

3. Describe the flow:
   For each step or node, provide:
   - Step name
   - Brief description of what it does
   - Which lane/layer it belongs to (for swimlane or layered)
   - What feeds into it and what it outputs

4. Are there branching paths or conditional flows? (yes/no — describe if yes)

5. Output filename (or press Enter for auto-generated):
```

**⚠️ STOP** — wait for user input.

---

## Step 3: Plan Layout

Plan the diagram before generating HTML and confirm with the user.

**Swimlane layout:**
- One horizontal lane per system/team
- Lane height: 120px (min 90px for lanes with one node)
- Lane label: vertical text on the left (40px wide label column)
- Nodes: evenly spaced within their lane (start x=100, increment 200px)
- Node size: 140px wide × 50px tall

**Linear layout:**
- Single row, nodes from left to right
- Stage labels above node groups
- Decision points: diamond shape (rotate rect 45°, scale 0.7)

**Layered layout:**
- Rows = layers; columns = processing stages
- Grid placement: row y = 80 + (row_index × 130), col x = 80 + (col_index × 200)

**Connection types:**
- Same-lane: straight horizontal line
- Cross-lane: cubic bezier curve (never straight — avoids lane divider overlap)
- Fan-out (1→N): branch arrows from right edge of source
- Fan-in (N→1): arrows converging to left edge of target

Present the plan:
```
Layout plan:

Type:  <type>
Lanes: <list>
Steps: <list with lane assignments>
Connections: <src → dst (label)>

Does this look right? Reply YES or describe changes.
```

**⚠️ STOP** — wait for confirmation.

---

## Step 4: Generate HTML

Output path: `<output_dir>/<title-slug>.html`

```bash
mkdir -p "<output_dir>"
```

Generate a single self-contained HTML file using the specifications below.

### CSS Custom Properties

```css
:root {
  --primary:   <primary_color>;
  --secondary: <secondary_color>;
  --accent:    <accent_color>;
  --font:      '<font_family>', system-ui, sans-serif;
  --bg:        #0e1117;
  --surface:   rgba(26,31,53,0.9);
  --lane-fill: rgba(255,255,255,0.025);
  --border:    rgba(255,255,255,0.1);
  --text:      #ccd6f6;
  --muted:     #8892b0;
}
body { margin:0; background:var(--bg); font-family:var(--font); }
#canvas { width:100vw; height:100vh; overflow:hidden; }
svg { width:100%; height:100%; cursor:grab; }
```

### Node Colors by Type

| Node type         | Color                 |
|-------------------|-----------------------|
| Source / input    | `#3b82f6`             |
| Process / compute | `var(--primary)`      |
| Storage / DB      | `var(--secondary)`    |
| Output / sink     | `var(--accent)`       |
| Decision          | `#f59e0b`             |
| External system   | `#6b7280`             |
| API / service     | `#10b981`             |
| Queue / stream    | `#8b5cf6`             |

### Lane SVG Template (swimlane)

```svg
<g class="lane" data-label="<LANE NAME>">
  <rect x="40" y="<y>" width="<diagram-width - 40>" height="<lane-height>"
        fill="var(--lane-fill)" stroke="rgba(255,255,255,0.06)" stroke-width="0.5"/>
  <text x="20" y="<y + lane-height/2>" text-anchor="middle"
        fill="var(--muted)" font-size="10" font-weight="700" letter-spacing="1.5"
        font-family="var(--font)"
        transform="rotate(-90,20,<y + lane-height/2>)"><LANE NAME></text>
</g>
```

### Node SVG Template

```svg
<g class="flow-node"
   data-id="<id>" data-name="<name>" data-type="<type>" data-description="<desc>"
   transform="translate(<x>,<y>)" style="cursor:pointer">
  <rect width="140" height="50" rx="6" fill="var(--surface)" stroke="<node-color>" stroke-width="1.5"/>
  <rect width="140" height="3" rx="1" fill="<node-color>" y="47"/>
  <text x="70" y="22" text-anchor="middle" fill="var(--text)"
        font-size="11" font-weight="600" font-family="var(--font)"><name></text>
  <text x="70" y="37" text-anchor="middle" fill="var(--muted)"
        font-size="9" font-family="var(--font)"><type></text>
</g>
```

For decision nodes, use a diamond instead:
```svg
<polygon points="70,5 135,27 70,49 5,27" fill="var(--surface)" stroke="#f59e0b" stroke-width="1.5"/>
```

### Arrow SVG Template

For **same-lane** (straight):
```svg
<g class="flow-arrow" data-src="<src>" data-dst="<dst>">
  <defs><marker id="fah-<id>" markerWidth="8" markerHeight="6" refX="8" refY="3" orient="auto">
    <polygon points="0 0, 8 3, 0 6" fill="var(--accent)" opacity="0.7"/>
  </marker></defs>
  <line x1="<x1>" y1="<y1>" x2="<x2>" y2="<y2>"
        stroke="var(--accent)" stroke-width="1.5" stroke-opacity="0.5"
        marker-end="url(#fah-<id>)"/>
  <text x="<midX>" y="<midY - 6>" text-anchor="middle"
        fill="var(--muted)" font-size="9"><label></text>
</g>
```

For **cross-lane** (bezier curve):
```svg
<path d="M <x1>,<y1> C <x1+80>,<y1> <x2-80>,<y2> <x2>,<y2>"
      fill="none" stroke="var(--accent)" stroke-width="1.5" stroke-opacity="0.45"
      stroke-dasharray="5,3" marker-end="url(#fah-<id>)"/>
```

Wrap all drawing elements in `<g id="flow-root">`.

### Toolbar HTML

```html
<div id="toolbar" style="position:fixed;top:0;left:0;right:0;height:44px;
     background:rgba(14,17,23,0.95);border-bottom:1px solid var(--border);
     display:flex;align-items:center;gap:8px;padding:0 16px;z-index:100;font-family:var(--font);">
  <span style="color:var(--text);font-size:13px;font-weight:600;flex:1;"><pipeline-name></span>
  <button onclick="scale=Math.min(4,scale*1.15);updateT()">+</button>
  <button onclick="scale=Math.max(0.2,scale*0.87);updateT()">−</button>
  <button onclick="scale=1;tx=0;ty=0;updateT()">Fit</button>
</div>
```

Button style: `background:rgba(255,255,255,0.08);border:1px solid var(--border);color:var(--text);padding:4px 10px;border-radius:4px;cursor:pointer;font-size:12px;`

### JavaScript (embed inline)

```javascript
let scale=1, tx=0, ty=0, dragging=false, lastX=0, lastY=0;
const svg  = document.querySelector('svg');
const root = document.getElementById('flow-root');

svg.addEventListener('wheel', e => {
  e.preventDefault();
  scale = Math.max(0.2, Math.min(4, scale * (e.deltaY > 0 ? 0.9 : 1.1)));
  updateT();
}, { passive: false });

svg.addEventListener('mousedown', e => {
  dragging=true; lastX=e.clientX; lastY=e.clientY; svg.style.cursor='grabbing';
});
document.addEventListener('mousemove', e => {
  if (!dragging) return;
  tx += e.clientX-lastX; ty += e.clientY-lastY;
  lastX=e.clientX; lastY=e.clientY; updateT();
});
document.addEventListener('mouseup', () => { dragging=false; svg.style.cursor='grab'; });

function updateT() {
  root.setAttribute('transform', `translate(${tx},${ty}) scale(${scale})`);
}

document.addEventListener('keydown', e => {
  if (e.key==='+'||e.key==='=') { scale=Math.min(4,scale*1.15); updateT(); }
  if (e.key==='-')              { scale=Math.max(0.2,scale*0.87); updateT(); }
  if (e.key==='f'||e.key==='F'||e.key==='0') { scale=1; tx=0; ty=0; updateT(); }
});

// Hover highlight
document.querySelectorAll('.flow-node').forEach(n => {
  n.addEventListener('mouseenter', () => {
    const id = n.dataset.id;
    document.querySelectorAll('.flow-node').forEach(x =>
      x.style.opacity = x.dataset.id===id ? '1' : '0.3');
    document.querySelectorAll('.flow-arrow').forEach(a =>
      a.style.opacity = (a.dataset.src===id || a.dataset.dst===id) ? '1' : '0.1');
  });
  n.addEventListener('mouseleave', () => {
    document.querySelectorAll('.flow-node, .flow-arrow').forEach(x => x.style.opacity='1');
  });
});
```

---

## Step 5: Deliver

```bash
open "<output_path>"
```

Tell the user:
```
Flow diagram generated: <output_path>

Controls:
  • Mouse wheel  — zoom in/out
  • Click + drag — pan
  • Hover node   — highlight its connections
  • F or 0       — reset view
  • +/- keys     — zoom

Would you like to:
  • Add or remove steps?
  • Change swimlane groupings?
  • Adjust colors or label text?
```

---

## Guardrails

- Wrap all SVG elements in `<g id="flow-root">` — zoom/pan depends on this.
- Cross-lane arrows must use bezier curves, not straight lines.
- All arrowhead marker IDs must be unique — use `fah-<src>-<dst>` format.
- Never draw connections between nodes not listed in the user's description.
- Replace all `<PLACEHOLDER>` text before writing the file.
- If `output_dir` doesn't exist, create it with `mkdir -p`.
