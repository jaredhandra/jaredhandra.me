# Responsive layout

Hero stacks under 600px; facts become single column.

## Sub-features
375 (mobile), 768, 1024+, content capped at 880px.

## How to get to it (user POV)
Narrow the window.

## Driving it with the browser pane
`resize_window` preset mobile / tablet / desktop; screenshot each; assert `document.documentElement.scrollWidth <= innerWidth`; at 375 `.hero` has one column.

## Gotchas
Reset with preset desktop afterwards.
