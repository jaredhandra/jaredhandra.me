---
name: verify-jaredhandra-me
description: Verify the jaredhandra.me static site (index.html, resume_jared_handra.html, Printroom tokens/CSS) by serving it locally and driving it in a browser at several widths and both themes. Use after any change to HTML, style.css, or printroom/*.css.
---

# Verify jaredhandra.me

Plain static site: `index.html`, `resume_jared_handra.html`, `style.css`, `printroom/` (copied kit CSS, never hand-edit), `img/face-halftone.png`. No build, no deps, no tests. Surface = a browser. Fonts (Schibsted Grotesk, EB Garamond) load from Google Fonts; offline they fall back to system fonts, so judge layout, not typography, when offline.

## Launch
```bash
scripts/serve.sh start   # serves repo root on 127.0.0.1:${VERIFY_PORT:-8765}, writes pid to .verify.pid
```
Ready = script prints `ready http://127.0.0.1:8765/`. Teardown: `scripts/serve.sh stop` (kills only the pid it started). Port busy by something else: it refuses; set `VERIFY_PORT`.

## Doctor
```bash
scripts/serve.sh doctor
```
Read-only: checks the pid is ours and alive, and that `/`, `/resume_jared_handra.html`, `/style.css`, `/printroom/tokens.css`, `/printroom/printroom.css`, `/img/face-halftone.png` all return 200.

## Drive
Use the built-in browser (`mcp__Claude_Browser__*`): `navigate` to `http://127.0.0.1:8765/`, then `resize_window` (mobile 375, tablet 768, desktop), `javascript_tool` to force a theme (`document.documentElement.dataset.theme="light"|"dark"`), `computer screenshot`. Reset with `resize_window preset desktop` after.
Stable handles: `.bar-nav a` (anchors `#work`, `#scouting`, `#details`, resume link), `.hero`, `.actions .pr-btn`, `.role`, `.facts`. Resume page: `.print-button`, `.job`, `h2`.
Run the checks listed in `features/`.

## Evidence
Save to `verify-evidence/` (repo root, untracked; gitignored): screenshots per width and theme, plus a short `notes.md` of what each proves. Proof standards: load the real page over HTTP (not `file://`), capture dark and light, at 375 and 1024+; confirm no horizontal overflow via `document.documentElement.scrollWidth <= innerWidth`; check the console for errors (`read_console_messages`) and failed requests (`read_network_requests`).

## Cleanup
`scripts/serve.sh stop`; `resize_window preset desktop`. Never delete `verify-evidence/`.

## Design rules to check (Printroom)
Colours only via tokens (no hex in `style.css`), type from the kit classes (`.display`, `.reading`, `.title`, `.body`, `.label`, `.pr-meta`), spacing `--space-*`, no italics, no em/en dashes, one `.pr-btn-accent` per page, no restyled components in `style.css`, gaps listed in `PRINTROOM-GAPS.md`.
```bash
grep -nE '#[0-9a-fA-F]{3,8}\b|\b(white|black)\b|italic' style.css   # expect no output
```
