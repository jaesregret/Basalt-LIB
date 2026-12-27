# Manual test guide

Run one demo at a time in an isolated Studio client. Record the viewport size, input device, DPI, theme and unexpected console messages. See [setup](README.md#quick-start).

## Motion and input

1. Rapidly open and close the window. Reverse a dropdown before it finishes expanding. Check for flashes, incorrect menu heights and stale overlays.
2. Alternate tabs and subtabs. Compact the sidebar, collapse groups and test dependent controls.
3. Click and drag a slider to each end. Check keyboard editing, numeric input such as 1e9, focus, empty lists, multiple selection and shortcuts.
4. Disable interface animations. Verify direct input still works, the camera stops spinning and motion resumes after re-enabling. Compare 30, 60 and 120 FPS where supported.
5. Exercise the four notification kinds, early dismissal, timed buttons, tooltips, dialogs, loading and the draggable watermark.

## 3D viewer

1. Open 3D viewer immediately after startup. The model should appear centered and begin rotating.
2. Drag with either mouse button, release and check damping. Scroll to both zoom limits and click Recenter. Check that rotation pauses during interaction.
3. Test touch orbit and pinch on a phone and tablet. Verify that scrolling returns after releasing a gesture, switching tabs or leaving the viewer.
4. Set the object to nil and an empty Model. Restore a Part, a tall model, a wide model and a model with an offset pivot. Resize and change DPI. Verify that Focus includes the whole subject.
5. Change ambient level, light direction and rotation speed. Try a negative speed. Toggle Grid and ShowReset at creation.
6. Hide the window, switch tabs and scroll the viewer fully out of view. Check the camera stays still. Show it again, then unload while rotating. Check for leftover connections, GUI, camera updates and scroll locks.

## Compatibility

Compare 75%, 100% and 150% DPI. Check all patterns and themes, optional decorations, long labels, disabled controls and text wrapping. Test image, video and passthrough content with authorized assets. Check both managers in a host supporting file access. Run the original example with only the repository URL changed. Repeat on touch and keyboard.
