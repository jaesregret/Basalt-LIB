# Basalt 0.3.0

A Luau UI library for Roblox, forked from [Obsidian](https://github.com/deividcomsono/Obsidian) at `9439493`. The default theme uses grayscale surfaces, BuilderSans labels, RobotoMono values and a 4 px spacing grid.

[Quick start](#quick-start) · [3D viewer](#3d-viewer) · [Motion](#motion) · [Charts](#charts) · [Components](#components) · [Themes](#themes) · [Type definitions](Library.d.luau) · [Changelog](CHANGELOG.md)

![Basalt showing a rangefinder camera built from Roblox Parts](assets/Viewport.jpg)

## Quick start

For a local Studio demo, put a ModuleScript named `Library` and one LocalScript in `StarterPlayerScripts`. Copy [Library.lua](Library.lua) into the ModuleScript and [examples/Charts.lua](examples/Charts.lua) into the LocalScript. Start Play. **Right Shift** hides and reopens this demo.

| Demo tab | What to try |
| --- | --- |
| Dashboard | Inspect frame rate and frame time, toggle the watermark and change the channel. |
| 3D viewer | Drag the camera model, zoom, recenter, change lighting and turn motion off. |
| Controls | Rebind the shortcut, select a color and choose multiple layers. |
| Alerts | Preview four notification types and dismiss a dialog. |
| Appearance | Change DPI and corner radius. Unload closes the UI and disconnects it. |

For the larger [Example.lua](Example.lua), use it in place of Charts.lua and add a sibling folder named `addons` with ModuleScripts named [ThemeManager](addons/ThemeManager.lua) and [SaveManager](addons/SaveManager.lua). Run one demo at a time. The example prefers local modules. The optional remote loader uses the [Basalt-LIB raw root](https://raw.githubusercontent.com/jaesregret/Basalt-LIB/main/Library.lua) and requires HTTP and dynamic code loading. In Studio, use local modules. The inherited external icon providers are optional.

### Minimal window

```lua
local Library = require(script.Parent.Library)
local Window = Library:CreateWindow({
    Title = "Basalt",
    Subtitle = "Client monitor",
    Footer = "0.3.0",
    Center = true,
    Pattern = "None",
    Animations = { Enabled = true, ToggleWindow = true, TabSwitch = true, Dropdown = true },
})
local tab = Window:AddTab("Dashboard")
local box = tab:AddLeftGroupbox("Preview")
box:AddDivider("Display")
box:AddSlider("Intensity", { Text = "Intensity", Default = 64, Min = 0, Max = 100, Rounding = 0 })
```

The following snippets use the same `Library`, `Window`, `tab` and `box`. Give each control a unique ID.

## 3D viewer

`AddViewport` accepts a BasePart, a Model or an empty slot. The viewer orbits the center of the model bounds, so an offset pivot does not move the subject out of frame. Fit uses all eight bounding-box corners, the viewport aspect ratio and the camera field of view. Auto rotation reserves space for the model as it turns. Small objects can use a narrower field of view on a library-owned camera.

```lua
local model = Instance.new("Model")
for i = 1, 3 do
    local part = Instance.new("Part")
    part.Anchored = true
    part.Size = Vector3.new(1, i, 1)
    part.Position = Vector3.new((i - 2) * 1.2, i / 2, 0)
    part.Parent = model
end

local viewer = box:AddViewport("Model", {
    Object = model,
    Clone = false,
    Interactive = true,
    Height = 240,
    AutoRotate = true,
    RotationSpeed = 12,
    Grid = true,
    ShowReset = true,
    Ambient = Color3.fromRGB(150, 150, 150),
    LightColor = Color3.fromRGB(240, 240, 240),
    LightDirection = Vector3.new(-1, -1, -0.7),
})
```

Drag with either mouse button or one finger to orbit. Use the wheel or a two-finger pinch to zoom. **Recenter** restores the fitted view. Interaction pauses automatic rotation until 1.25 seconds after release. The demo uses a [rangefinder made from Parts](Example.lua) and includes an empty-state toggle.

| Option | Default | Behavior |
| --- | --- | --- |
| `Object`, `Camera` | Optional | Supply a Part or Model and optionally your own Camera. |
| `Clone` | true | The initial object is cloned. With false, the viewer takes ownership of the supplied instance. |
| `AutoFocus` | true | Fit on mounting and resizing. Set false to preserve custom framing. |
| `Interactive` | false | Enable mouse and touch controls. |
| `Height`, `Visible` | 200, true | Control the layout and visibility. |
| `AutoRotate`, `RotationSpeed` | false, 18 | Degrees per second. Negative values reverse direction. |
| `Grid`, `ShowReset` | true, true | Toggle the theme-aware grid and Recenter button separately. |
| `EmptyText` | No model | Displayed when there is no object or the model has no parts. |
| `Ambient`, `LightColor`, `LightDirection` | Neutral | Set two Color3 values and a Vector3 light direction. |

| Method | Result |
| --- | --- |
| `viewer:SetObject(object, clone)` | Replace the current object. Pass true to clone the replacement. The previous owned object is destroyed. Pass nil to clear the view. |
| `viewer:Focus()` | Recalculate bounds after changing geometry and restore the fitted camera. |
| `viewer:Rotate(yaw, pitch)`, `viewer:Zoom(amount)` | Rotate in degrees or zoom by a distance in studs. Positive zoom moves inward. |
| `viewer:SetDistance(studs)`, `viewer:GetDistance()` | Set or read the distance from the bounds center. Zoom limits scale with fit distance and near clipping. |
| `viewer:SetAutoRotate(enabled, speed)` | Change automatic rotation and optionally its speed. |
| `viewer:SetLighting(ambient, color, direction)` | Change lighting. Pass nil to preserve any component. |
| `SetCamera`, `SetCameraCFrame`, `GetCameraCFrame`, `SetFieldOfView`, `LookAt` | Use the existing camera API. Call Focus after a field-of-view change to refit. |
| `SetInteractive`, `SetVisible`, `SetHeight`, `Destroy` | Change input, visibility and layout or release this viewer. |

Camera updates stop when the viewer is hidden, fully clipped, off screen or idle. Destroying the viewer or calling `Library:Unload()` releases the render connection, input listeners and owned camera.

## Motion

Transitions use TweenService with **Quad Out** over **120–180 ms**. A new tween cancels the previous tween affecting the same property. Window fades reverse from their current opacity and interrupted dropdown transitions reuse the current height. Slider tracking, camera damping, auto rotation and the optional loading spinner use elapsed time. Notification timers and timed button waits follow their configured durations.

```lua
Window:SetAnimations({ Enabled = false }) -- disable motion, including auto rotation
Window:SetAnimations({ Enabled = true, TabSwitch = true, Dropdown = true }, 0.16, 8, "bottom")
```

Pass the same flags through `CreateWindow({ Animations = ... })`. The individual flags are `ToggleWindow`, `TabSwitch`, `Groupbox`, `Dropdown`, `KeyPicker` and `ColorPicker`. The optional arguments after the flags set tab duration in seconds, travel in pixels and direction. Duration is clamped to 0.12–0.18 seconds. The default travel is 8 pixels. Set `LoadingIconTweenTime` to zero for a stationary loading icon.

## Charts

![Live frame rate and frame time plots in the Studio client](assets/Basalt.jpg)

```lua
local chart = tab:AddRightGroupbox("Latency"):AddChart("Latency", {
    Mode = "Line", Unit = "ms", Decimals = 1, Capacity = 32,
    Values = { 14, 18, 12, 13, 16 },
})
chart:Push(15.4)
chart:SetValues({}) -- clear the series
```

Choose `Line` or `Bars`. History holds 2–64 finite samples. Set `Min` and `Max` for fixed bounds or omit them for automatic scaling. Set `Height`, `StartLabel`, `EndLabel` and `Visible` for layout. Push appends one value and SetValues replaces the series. Charts reuse their drawing objects and do not start their own loops.

The demo shares one connection between the two plots. Approximately every 250 ms it reports average FPS and peak frame time for that interval. Sampling pauses outside the Dashboard and when the window is hidden.

## Components

| Category | Supported features | API |
| --- | --- | --- |
| Window | Resize, dock and compact the sidebar | `CreateWindow`, `SetSnapping`, `SetCompact`, `SetSidebarWidth` |
| Navigation | Standard tabs, key tabs, custom tabs and subtabs | `AddTab`, `AddCustomTab`, `AddKeyTab`, `AddSubTab` |
| Layout | Two-column groups and nested tabboxes | `AddLeftGroupbox`, `AddRightGroupbox`, `AddLeftTabbox`, `AddRightTabbox` |
| Dependencies | Show controls when other values match | `AddDependencyBox`, `AddDependencyGroupbox`, `SetupDependencies` |
| Text and buttons | Labels, dividers, buttons and sub-buttons | `AddLabel`, `AddDivider`, `AddButton` |
| State | Switches, checkboxes, disabled and hidden controls | `AddToggle`, `AddCheckbox`, `SetDisabled`, `SetVisible` |
| Values | Text, numeric entry and sliders | `AddInput`, `AddSlider`, `SetValue` |
| Lists | Searchable single and multiple selection with separators | `AddDropdown`, `DropdownDivider` |
| Control add-ons | Color, transparency, shortcuts and settings | `AddColorPicker`, `AddKeyPicker`, `AddSettings` |
| Charts | Lines, bars and bounded history | `AddChart`, `Push`, `SetValues` |
| Media | Images, videos, 3D previews and custom UI | `AddImage`, `AddVideo`, `AddViewport`, `AddUIPassthrough` |
| Feedback | Notifications, dialogs, tooltips and menus | `Notify`, `AddDialog`, `AddTooltip`, `AddContextMenu` |
| Loading | Progress, messages and errors | `CreateLoading`, `SetMessage`, `SetCurrentStep`, `ShowErrorPage` |
| Overlays | Draggable labels, buttons and metrics | `AddDraggableLabel`, `AddDraggableButton`, `AddDraggableImageButton`, `SetWatermarkVisibility` |
| Appearance | Scale, fonts, corners, backgrounds and motion | `SetDPIScale`, `SetFont`, `SetCornerRadius`, `SetBackgroundImage`, `SetAnimations` |
| Events | Changes, subscriptions and teardown | `OnChanged`, `GiveSignal`, `OnUnload`, `Unload` |

## Themes

The [ThemeManager](addons/ThemeManager.lua) includes 27 presets, a contrast report and custom theme JSON. Default is monochrome. The original default is named Obsidian. The additional presets are Slate, Lichen, Copper, Fjord, Oxblood, Sand, Ink and Ash. See [contrast measurements](VERIFICATION.md).

Use `ShowLogo`, `Subtitle`, `ActiveMarker`, `TabButtonsStyle.Indicator` and `CornerMarks` independently. A supplied `Icon` takes precedence over the logo. The background `Pattern` accepts `None`, `Grid`, `Dots` or `Hatch`. Use `Library:SetDPIScale(100)` for 100% scale.

The [SaveManager](addons/SaveManager.lua) supports configuration JSON, ignored control IDs and automatic loading. Disk-backed profiles require the host's filesystem functions. The full example offers in-memory theme selection in Studio.

## Notifications and cleanup

```lua
Library:Notify({ Kind = "Success", Title = "Applied", Description = "Settings updated", Time = 4 })
Library:SetWatermarkVisibility(true)
```

Notification kinds are `Info`, `Success`, `Warning` and `Error`. Omit Kind for the original layout. The watermark shows FPS, ping and local time. Hide it with `SetWatermarkVisibility(false)` or use `SetWatermark(text)` for manual text. Register external connections with `Library:GiveSignal(connection)` and shutdown callbacks with `Library:OnUnload(callback)`. Call `Library:Unload()` when finished.

## Project

[Implementation plan](PLAN.md) · [Manual test guide](TESTING.md) · [Verification](VERIFICATION.md) · [Upstream guide](https://docs.mspaint.cc/obsidian)

Based on [Obsidian](https://github.com/deividcomsono/Obsidian) and [LinoriaLib](https://github.com/mstudio45/LinoriaLib). [MIT license](LICENSE). Copyright (c) 2025 deividcomsono and Copyright (c) 2026 Regret.
