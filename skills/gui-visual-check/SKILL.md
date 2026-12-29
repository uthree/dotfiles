---
name: gui-visual-check
description: >-
  Procedure for visually and interactively verifying GUI changes via headless
  rendering, live screenshots, and computer-use automation before finishing a
  task. Load whenever creating or editing any desktop or web GUI (GPUI, native
  apps, HTML/CSS/JS, etc.).
---

# GUI Visual & Interactive Verification

Whenever you create or modify a GUI, compiling and passing unit tests is not
enough. Verify how the UI actually looks and behaves before reporting
completion.

## 1. Choose the verification method

Pick the highest-fidelity method available in the current environment:

1. **Live app + Computer Use (preferred when available)**
   - Launch the built app (or open the web page) and take a screenshot to
     inspect the rendered pixels directly (e.g., via `windows-mcp`
     `Screenshot` / `Snapshot`, or browser automation tools when working on web
     UI).
   - Actively exercise the changed UI: click buttons, open dialogs/menus, type
     into inputs, toggle modes/themes, resize the window (including minimum
     width/height), and verify that state updates and layout remain intact.
   - Inspect every captured screenshot yourself (read the image file if saved
     to disk) rather than assuming the UI looks right.
2. **Live app + Screenshot (when display is available without computer-use)**
   - Launch the app, capture the window to a temporary PNG, and inspect the
     image directly with your file-reading tool.
3. **Headless rendering (when no interactive display or project provides it)**
   - Use the project's headless render / screenshot test / snapshot command to
     render the affected screens or components to images and inspect them.
4. **If none are possible**
   - Do not claim the UI was visually verified. Explicitly report why rendering
     or capture could not be run in this environment and what remains unverified.

## 2. What to inspect

- **Layout & clipping**: No overlapping text/controls, no unintended clipping
  or overflow under both typical and narrow/minimum window sizes (watch CJK
  text wrapping and `min_w_0` / `min_h_0` constraints).
- **Hierarchy & readability**: Clear primary action, sufficient contrast,
  aligned labels/values, and proper spacing.
- **Themes & states**: Check light and dark appearances if supported, plus
  empty, loading, disabled, hover/focus, and error states relevant to the edit.
- **Interactive behavior** (with computer-use): Controls respond as expected,
  keyboard navigation (Tab / Enter / Space / Esc) works, and dialogs/panels
  open, scroll, and dismiss cleanly.

## 3. Clean up

- Close any app window or background process you launched solely for
  verification before ending your turn (unless the user asked to leave it open).
- Remove temporary screenshot files from the repository working tree so they
  are never accidentally committed.
