# Resume page

Standalone printable page, follows OS theme (prints light), Printroom tokens.

## Sub-features
Print / Save as PDF button (hidden in print), summary, experience, scouting, projects, education, skills.

## How to get to it (user POV)
Home > Resume.

## Driving it with the browser pane
Navigate to `/resume_jared_handra.html`; assert `.ui-noprint button` visible, `document.documentElement.dataset.theme === "light"`, scrollWidth <= innerWidth, 3 `h2` ... (count `h2` and compare to source). Print layout: emulate print is not available in the pane; check the `@media print` rule exists in the stylesheet via `document.styleSheets`.

## Gotchas
The print button calls `window.print()`, which opens a dialog; do not click it in automation.
