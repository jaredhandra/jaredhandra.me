# Theme

`<html data-theme>` is set from `prefers-color-scheme` by an inline script and updates on change.

## Sub-features
Dark (warm black) and light (paper). No manual toggle.

## How to get to it (user POV)
Change OS appearance.

## Driving it with the browser pane
`resize_window` with `colorScheme: "light"|"dark"` then reload; assert `document.documentElement.dataset.theme` matches and `getComputedStyle(document.body).backgroundColor` changes. Screenshot both.

## Gotchas
Setting `dataset.theme` by hand does not trigger the media listener; it only previews tokens.
