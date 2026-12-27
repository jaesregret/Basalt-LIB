# Verification

## 0.3.0 • Studio desktop client

Both Example.lua and examples/Charts.lua were loaded as local scripts with the library in a Play client. The full example also used the two local managers. These checks did not publish or save a Roblox place.

- The 3D viewer fitted tall (2 × 65 × 2), wide (30 × 1 × 1), large (350 × 220 × 110) and tiny (0.05 × 0.04 × 0.03) Parts. The test projected all eight corners into the camera frustum and checked near clipping. The largest normalized coordinate was between 0.84 and 0.88.
- Checked mouse orbit, wheel zoom, minimum and maximum distance, object removal and replacement, hidden camera suspension, resumption and the global animation switch. The opening fade temporarily reparents the window. The viewer now rebuilds its visibility listeners on ancestry changes.
- Tested rapid window toggles, dropdown reversals, slider dragging and tab changes. After Unload the test viewer reported Destroyed and an empty Connections list.
- Compilation succeeded. The five-file Selene comparison retained 14 errors and 381 warnings from the original baseline. The standalone analyzer lacks Roblox types and also reaches inference limits. StyLua still reports differences in inherited files. The chart demo passes standalone StyLua and Selene checks.

The desktop checks do not measure GPU time or prove identical results at every frame rate. Touch, physical mobile hardware, the remote loader and file-backed persistence remain unverified. See [manual checks](TESTING.md).

## 0.2.0 • Charts

The Studio client checks covered empty, single-value and constant series, history rollover, invalid numbers, tab switching and teardown. A synthetic benchmark timed 12 batches of 20 pairs of Push calls with os.clock. Median batch averages were 220 microseconds per pair for the prototype and 73 microseconds after optimization. No GUI objects were added or removed during 240 updates. Rendering time is excluded.

## 0.1.0 • Original static checks

The initial seven stages compared Library.lua, Library.d.luau, Example.lua and both managers against Obsidian 9439493. All stages compiled. The checks found no missing named methods. StyLua reported differences in all five files, and Selene reported 14 errors and 381 warnings at each stage. The independent Luau analyzer reported 2,084 diagnostics on the original and 2,096 after stage seven. These historical counts are separate from the 0.3.0 tests.

## Palette contrast

Minimum calculated ratios use relative sRGB luminance for solid foreground, secondary and accent tokens on background, element and selected surfaces, plus dark text on the accent. This calculation excludes compositing, disabled states, images and user content.

| Theme | Minimum |
| --- | ---: |
| Default | 4.99 |
| Slate | 6.49 |
| Lichen | 6.28 |
| Copper | 6.47 |
| Fjord | 6.49 |
| Oxblood | 6.63 |
| Sand | 6.19 |
| Ink | 6.50 |
| Ash | 6.44 |
