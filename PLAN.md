# Implementation plan

Start from Obsidian 9439493. Preserve existing public methods, theme registration, DPI behavior, lifecycle hooks, storage formats and the original MIT notice.

## 0.1.0

1. Define neutral palette tokens, typography, reusable sizes and timing.
2. Style windows, search, compact sidebars, navigation, warnings, dependencies, groupboxes and tabboxes.
3. Refine toggles, checkboxes, buttons, labels and dividers.
4. Style sliders, inputs, virtualized dropdowns, color pickers and shortcuts.
5. Add four notification kinds and optional live metrics. Align dialogs, tooltips, menus and loading.
6. Add optional logo, subtitle, markers and patterns. Check eight additional themes for contrast.
7. Extend the examples, type declarations and documentation. Preserve images, video, custom UI, mobile controls and draggable overlays.

## 0.2.0

Add bounded line and bar charts with reusable drawing objects. Verify sampling, hidden tabs and cleanup in the Studio client.

## 0.3.0

Centralize tween cancellation and timing. Keep continuous motion independent of frame rate. Extend AddViewport with bounds-aware framing, damping, lighting, visibility tracking, automatic orbit, optional grid and recentering. Build a rangefinder from Parts for both examples. Document the English API and tests.

See [testing](TESTING.md) and [verification](VERIFICATION.md).
