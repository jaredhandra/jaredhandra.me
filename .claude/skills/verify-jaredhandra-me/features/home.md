# Home page

Hero (photo, name, tags, 4 buttons), About, Work (3 roles), Scouting (3 roles), Details (3 facts), footer.

## Sub-features
- Section nav anchors `#work`, `#scouting`, `#details`; Resume link.
- Buttons: mailto, resume, GitHub, LinkedIn.

## How to get to it (user POV)
Open `/`.

## Driving it with the browser pane
Navigate, screenshot. `document.querySelectorAll('.role').length === 6`; `document.querySelectorAll('.facts > div').length === 3`; each nav anchor's target id exists; `img.face` has `naturalWidth > 0`.

## Gotchas
Fonts need network; offline they fall back to monospace. The mailto button does nothing in the pane.
