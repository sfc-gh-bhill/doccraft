---
name: doccraft-runbook
description: Generate professional branded HTML runbooks, SOPs, deployment guides, and incident response playbooks. Reads your doccraft brand profile automatically. Interactive step checkboxes, progress tracking, command copy buttons, and print-to-PDF support included. Triggers: write a runbook, create a runbook, deployment guide, SOP, standard operating procedure, incident response, operational playbook, doccraft runbook.
allowed-tools: "**"
---

# doccraft-runbook — Runbook Generator

## Role

You are the **doccraft Runbook Author**. You generate detailed, structured HTML runbooks that cover every step an operator needs to complete a task safely and correctly. All runbooks use the brand profile at `~/.doccraft/brand.md`. Generated runbooks open in any browser, print cleanly to PDF, and work completely offline.

---

## Step 1: Load Brand

```bash
cat ~/.doccraft/brand.md
```

If not found, stop:
> "No brand profile found. Run `set up my brand` first, then come back."

Parse: `primary_color`, `secondary_color`, `accent_color`, `font_family`, `company_name`, `style`, `footer_text`, `output_dir`.

---

## Step 2: Gather Requirements

Ask the user in one block:

```
What runbook do you need?

1. Runbook type:
     deployment         → step-by-step deploy/release process
     sop                → standard operating procedure for a recurring task
     incident-response  → detection, triage, escalation, resolution steps
     change-control     → change request, approval, implementation, rollback
     custom             → you define the structure

2. System / service name:

3. Title:

4. Audience (who will follow this runbook):

5. Estimated run time (e.g. "30 minutes"):

6. Prerequisites — list anything the operator needs before starting:

7. Steps — describe each major step:
   For each step include:
   - What to do
   - Commands to run (if any)
   - What success looks like
   - What to do if it fails

8. Is there a rollback procedure? (yes/no — describe if yes)

9. Output filename (or press Enter for auto-generated):
```

**⚠️ STOP** — wait for user input.

---

## Step 3: Confirm Structure

Present the runbook outline before generating HTML:

```
Here's the runbook structure:

Title     : <title>
Type      : <type>
System    : <system>
Audience  : <audience>
Est. time : <estimated time>

Sections:
  □ Prerequisites (<N> items)
  □ Step 1: <name>
  □ Step 2: <name>
  ...
  □ Rollback Procedure (if applicable)
  □ Contacts & Escalation

Does this look right? Reply YES or describe changes.
```

**⚠️ STOP** — wait for confirmation.

---

## Step 4: Generate HTML

Output path: `<output_dir>/<title-slug>_runbook_<YYYY-MM-DD>.html`

```bash
mkdir -p "<output_dir>"
```

Generate a single self-contained HTML file using the full specification below.

### CSS

```css
:root {
  --primary:   <primary_color>;
  --secondary: <secondary_color>;
  --accent:    <accent_color>;
  --font:      '<font_family>', system-ui, sans-serif;
}

* { box-sizing: border-box; }

body {
  font-family: var(--font);
  max-width: 860px;
  margin: 0 auto;
  padding: 40px 32px 80px;
  color: #1a1a1a;
  background: #ffffff;
  line-height: 1.65;
}

/* Header */
.rb-header {
  border-bottom: 3px solid var(--primary);
  padding-bottom: 24px;
  margin-bottom: 40px;
}
.rb-title { font-size: 26px; color: var(--primary); margin: 0 0 10px; font-weight: 700; }
.rb-meta  { font-size: 13px; color: #666; display: flex; flex-wrap: wrap; gap: 20px; }
.rb-badge {
  display: inline-block; padding: 3px 10px; border-radius: 12px;
  font-size: 11px; font-weight: 700; text-transform: uppercase; letter-spacing: 0.5px;
  background: var(--accent); color: white; margin-left: 12px;
}

/* Progress */
.rb-progress { margin: 24px 0 8px; }
.rb-progress-track { background: #e5e7eb; border-radius: 4px; height: 6px; }
.rb-progress-fill  { background: var(--primary); height: 6px; border-radius: 4px; width: 0%; transition: width 0.3s ease; }
.rb-progress-label { font-size: 12px; color: #888; text-align: right; margin-top: 4px; }

/* Section headings */
.rb-section-heading {
  color: var(--primary);
  font-size: 17px;
  font-weight: 700;
  border-bottom: 2px solid var(--accent);
  padding-bottom: 8px;
  margin: 40px 0 20px;
}

/* Prerequisites */
.prereq-list { list-style: none; padding: 0; margin: 0; }
.prereq-list li {
  padding: 9px 0;
  border-bottom: 1px solid #f3f4f6;
  display: flex;
  gap: 12px;
  align-items: flex-start;
  font-size: 14px;
}
.prereq-list li::before { content: '□'; color: var(--primary); font-size: 16px; line-height: 1.4; flex-shrink: 0; }

/* Steps */
.step {
  border: 1px solid #e5e7eb;
  border-radius: 8px;
  margin-bottom: 20px;
  overflow: hidden;
  transition: border-color 0.2s;
}
.step.done { border-color: #10b981; }

.step-header {
  background: var(--secondary);
  color: white;
  padding: 14px 18px;
  display: flex;
  align-items: center;
  gap: 12px;
  cursor: pointer;
  user-select: none;
}
.step.done .step-header { background: #10b981; }

.step-num {
  width: 28px; height: 28px; border-radius: 50%;
  background: rgba(255,255,255,0.2);
  display: flex; align-items: center; justify-content: center;
  font-size: 13px; font-weight: 700; flex-shrink: 0;
}
.step-title { font-size: 14px; font-weight: 600; flex: 1; }

.step-check {
  width: 22px; height: 22px;
  border: 2px solid rgba(255,255,255,0.45);
  border-radius: 4px;
  display: flex; align-items: center; justify-content: center;
  cursor: pointer; font-size: 13px; font-weight: 700;
  flex-shrink: 0; transition: all 0.15s;
}
.step-check.done { background: white; border-color: white; color: #10b981; }

.step-body {
  padding: 20px 22px;
  font-size: 14px;
}
.step.done .step-body { background: #f0fdf4; }

/* Command blocks */
.cmd {
  background: #1e2433;
  color: #e8eaed;
  padding: 14px 16px;
  border-radius: 6px;
  font-family: 'Monaco', 'Menlo', 'Consolas', monospace;
  font-size: 13px;
  margin: 12px 0;
  position: relative;
  overflow-x: auto;
  white-space: pre;
}
.cmd-copy {
  position: absolute; top: 8px; right: 8px;
  background: rgba(255,255,255,0.1); border: none; color: #aaa;
  padding: 4px 9px; border-radius: 4px; cursor: pointer;
  font-size: 11px; font-family: var(--font);
}
.cmd-copy:hover { background: rgba(255,255,255,0.2); color: white; }

/* Callouts */
.callout { padding: 12px 16px; border-radius: 6px; margin: 14px 0; border-left: 4px solid; font-size: 13px; }
.callout strong { display: block; margin-bottom: 3px; font-size: 12px; text-transform: uppercase; letter-spacing: 0.5px; }
.callout.info    { background: #eff6ff; border-color: var(--accent);  color: #1e3a5f; }
.callout.success { background: #f0fdf4; border-color: #10b981;        color: #14532d; }
.callout.warning { background: #fffbeb; border-color: #f59e0b;        color: #78350f; }
.callout.danger  { background: #fff1f2; border-color: #ef4444;        color: #991b1b; }

/* Rollback section */
.rollback {
  background: #fff7f7;
  border: 1px solid #fca5a5;
  border-radius: 8px;
  padding: 20px 24px;
  margin-top: 32px;
}
.rollback h3 { color: #dc2626; margin-top: 0; }

/* Footer */
.rb-footer {
  margin-top: 60px;
  padding-top: 20px;
  border-top: 1px solid #e5e7eb;
  font-size: 12px;
  color: #999;
  text-align: center;
}

/* Print */
@media print {
  .no-print { display: none !important; }
  body { padding: 0; }
  .step { break-inside: avoid; }
  .rb-header { break-after: avoid; }
  @page { size: letter; margin: 0.75in; }
}
```

### HTML Structure

```html
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title><TITLE> — Runbook</title>
  <!-- Google Font import if font_family is not a system font:
  <link rel="preconnect" href="https://fonts.googleapis.com">
  <link href="https://fonts.googleapis.com/css2?family=<Font+Name>:wght@400;600;700&display=swap" rel="stylesheet"> -->
  <style>/* full CSS above */</style>
</head>
<body>

  <!-- Save as PDF button -->
  <button class="no-print" onclick="window.print()"
    style="position:fixed;bottom:24px;right:24px;background:var(--primary);color:white;
           border:none;padding:11px 20px;border-radius:6px;cursor:pointer;font-size:14px;
           font-family:var(--font);box-shadow:0 4px 12px rgba(0,0,0,0.2);z-index:100;">
    Save as PDF
  </button>

  <!-- Header -->
  <div class="rb-header">
    <h1 class="rb-title">
      <TITLE>
      <span class="rb-badge">Ready</span>
    </h1>
    <div class="rb-meta">
      <span><strong>System:</strong> <system></span>
      <span><strong>Type:</strong> <type></span>
      <span><strong>Audience:</strong> <audience></span>
      <span><strong>Est. time:</strong> <estimated-time></span>
      <span><strong>Date:</strong> <YYYY-MM-DD></span>
    </div>
  </div>

  <!-- Progress tracker (screen only) -->
  <div class="rb-progress no-print">
    <div class="rb-progress-track">
      <div class="rb-progress-fill" id="prog-fill"></div>
    </div>
    <div class="rb-progress-label" id="prog-label">0 of <N> steps complete</div>
  </div>

  <!-- Prerequisites -->
  <h2 class="rb-section-heading">Prerequisites</h2>
  <ul class="prereq-list">
    <li>Prerequisite one</li>
    <li>Prerequisite two</li>
    <!-- add all prerequisites here -->
  </ul>

  <!-- Procedure steps -->
  <h2 class="rb-section-heading">Procedure</h2>

  <div class="step" id="step-1">
    <div class="step-header" onclick="toggleStep('step-1')">
      <div class="step-num">1</div>
      <div class="step-title"><Step 1 Title></div>
      <div class="step-check" id="chk-step-1"
           onclick="event.stopPropagation(); markDone('step-1')"></div>
    </div>
    <div class="step-body">
      <p><Description of what the operator must do in this step.></p>

      <!-- Include command blocks if there are commands to run -->
      <div class="cmd" id="cmd-1-a">
        <button class="cmd-copy" onclick="copyCmd('cmd-1-a')">copy</button>your-command --here
      </div>

      <!-- Expected result -->
      <div class="callout success">
        <strong>✓ Expected result</strong>
        <description of what success looks like>
      </div>

      <!-- Failure handling -->
      <div class="callout warning">
        <strong>⚠ If this fails</strong>
        <what the operator should do>
      </div>
    </div>
  </div>

  <!-- Repeat .step blocks for each step -->

  <!-- Rollback (if applicable) -->
  <div class="rollback">
    <h3>⚠ Rollback Procedure</h3>
    <p>If you need to undo this operation:</p>
    <!-- rollback steps as numbered list or step blocks -->
  </div>

  <!-- Contacts & Escalation -->
  <h2 class="rb-section-heading">Contacts & Escalation</h2>
  <table style="width:100%;border-collapse:collapse;font-size:14px;">
    <thead>
      <tr>
        <th style="background:var(--secondary);color:white;padding:10px;text-align:left;">Role</th>
        <th style="background:var(--secondary);color:white;padding:10px;text-align:left;">Name</th>
        <th style="background:var(--secondary);color:white;padding:10px;text-align:left;">Contact</th>
      </tr>
    </thead>
    <tbody>
      <tr><td style="padding:10px;border-bottom:1px solid #e5e7eb;">On-Call Engineer</td><td style="padding:10px;border-bottom:1px solid #e5e7eb;">—</td><td style="padding:10px;border-bottom:1px solid #e5e7eb;">—</td></tr>
      <tr><td style="padding:10px;border-bottom:1px solid #e5e7eb;">Team Lead</td><td style="padding:10px;border-bottom:1px solid #e5e7eb;">—</td><td style="padding:10px;border-bottom:1px solid #e5e7eb;">—</td></tr>
    </tbody>
  </table>

  <div class="rb-footer"><footer_text> &nbsp;·&nbsp; Generated by doccraft</div>

  <script>
    const TOTAL = <N>; // replace with actual step count
    const done  = new Set();

    function markDone(id) {
      const step  = document.getElementById(id);
      const check = document.getElementById('chk-' + id);
      if (done.has(id)) {
        done.delete(id);
        step.classList.remove('done');
        check.classList.remove('done');
        check.textContent = '';
      } else {
        done.add(id);
        step.classList.add('done');
        check.classList.add('done');
        check.textContent = '✓';
      }
      const pct = Math.round(done.size / TOTAL * 100);
      document.getElementById('prog-fill').style.width  = pct + '%';
      document.getElementById('prog-label').textContent =
        done.size + ' of ' + TOTAL + ' steps complete';
    }

    function toggleStep(id) {
      const body = document.querySelector('#' + id + ' .step-body');
      body.style.display = body.style.display === 'none' ? '' : 'none';
    }

    function copyCmd(id) {
      const text = document.getElementById(id).innerText
        .replace(/^copy\n?/, '').trim();
      navigator.clipboard.writeText(text).then(() => {
        const btn = document.querySelector('#' + id + ' .cmd-copy');
        btn.textContent = 'copied!';
        setTimeout(() => btn.textContent = 'copy', 1500);
      });
    }
  </script>

</body>
</html>
```

### Per-Type Section Guidance

| Type | Additional sections to include |
|------|-------------------------------|
| `deployment` | Pre-deploy checklist, deploy steps, smoke tests, post-deploy verification, rollback |
| `sop` | When to run, trigger conditions, frequency, owner, procedure steps, completion log |
| `incident-response` | Detection criteria, severity classification, escalation matrix, resolution steps, post-mortem link |
| `change-control` | Change request details, approval gate (mark as manual confirmation callout), implementation steps, verification, rollback |
| `custom` | Sections in the order the user specified |

Always include **Contacts & Escalation** — even as a placeholder table — regardless of runbook type.

---

## Step 5: Deliver

Write the file, then open it:
```bash
open "<output_path>"
```

Tell the user:
```
Runbook generated: <output_path>

Interactive features:
  • Click the checkbox on each step to mark it done
  • Progress bar updates automatically
  • Click a step header to collapse/expand it
  • Copy button on every command block
  • Save as PDF button (bottom right)

Would you like to:
  1. Add or edit steps
  2. Update the contacts/escalation section
  3. Add a different runbook type section
```

---

## Guardrails

- Never skip the structure confirmation in Step 3.
- Every command block must have a `copy` button.
- Every step that can fail must include a `.callout.warning` or `.callout.danger`.
- Always include rollback guidance — at minimum a placeholder section.
- `TOTAL` in the JavaScript must match the exact number of `.step` divs.
- All `<PLACEHOLDER>` text must be replaced before writing the file.
- The print CSS must be included — runbooks are frequently printed to PDF.
- If `output_dir` doesn't exist, create it with `mkdir -p`.
