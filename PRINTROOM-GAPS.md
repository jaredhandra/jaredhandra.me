# Printroom gaps found while adopting the kit

The site now uses the generated Workbench kit in `kit/` (`node tools/make-kit.mjs <folder> --looks printroom` there; copy `kit.css`, `fonts.css` and `.design-kit`). Gaps 1, 2, 3, 6 and 8 are closed by `.ui-print`, `.ui-doc`, `.ui-entry`, `.ui-thread` and `.ui-topbar`, and their workarounds are gone. The rest are open.

What this site needed that the kit (`133792c`) lacks, and the workaround in `style.css`.

1. **Print type scale for a dense one-page document.** Kit print rules only swap colours. A two-page resume needs smaller text (9 to 14pt) than the 13 to 52px screen scale. Workaround: pt sizes for `.resume` inside `@media print` in `style.css`, plus `@page` size and margins. Suggest: a `.pr-print` or `.pr-doc` mode, or a documented print scale.
2. **Document layout: side column plus main.** No class for a sticky identity column (plate, name, contact) beside long reading. Workaround: a `.page` grid and `.who` column in `style.css`. Suggest: a `.pr-doc` layout.
3. **Job or entry header (title left, dates right).** No row for "title, meta right-aligned". Workaround: flex `.job-header` and `.role header`. Suggest: `.pr-entry`.
4. **Hairline fact rows (label over text).** `.pr-spec` is a column strip, so a single fact per `dl` stands in for a stacked list. Suggest: a vertical `.pr-spec` variant.
5. **Bullet lists.** `.pr-prose` styles `ul`, but role bullets sit outside prose and need list-style and indent. Workaround: `list-style: disc; padding-left` in `style.css`.
6. **Thread without dots in print.** The kit's print rule hides the dots but keeps each `li` as a flex row; the resume needs the role and dates on one line. Workaround: print rules for `.pr-thread li` in `style.css`.
7. **Plate has no portrait sizing.** `.pr-plate` is `inline-block`; a fixed-width portrait needs a width. Workaround: `.face { width }`.
8. **Site header bar.** No top bar for a static page (mark plus links). `AppShell` is React and app-shaped. Workaround: `.bar` flex row in `style.css`, with `label` type. Suggest: a `.pr-bar-site` or documented static header.
9. **Halftone helper.** No tool to make a halftone from a photo; the kit says copy from the starter's canvas Art. Workaround: ordered-dither PNG made once with ffmpeg and a Bayer 8x8 matrix (`img/face-halftone.png`), reusing the earlier resume script.
10. **Theme from OS.** AGENTS.md gives the snippet; no static-page helper. Copied the inline script.
