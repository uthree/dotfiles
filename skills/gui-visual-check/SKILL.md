---
name: gui-visual-check
description: >-
  Procedure for visually and interactively verifying GUI changes before
  finishing a task, prioritizing non-intrusive background methods (headless
  rendering, test harnesses, headless browsers, Xvfb) and asking the user before
  taking over mouse/keyboard via desktop computer-use. Load whenever creating or
  editing any desktop or web GUI (GPUI, native apps, HTML/CSS/JS, etc.).
---

# GUI Visual & Interactive Verification

Whenever you create or modify a GUI, compiling and passing unit tests is not
enough. Verify how the UI actually looks and behaves before reporting
completion, **without disrupting the user's ongoing work whenever possible**.

## 1. Choose the verification method (non-intrusive first)

Pick the highest-fidelity **background / non-intrusive** method available before
considering tools that take over the user's mouse or keyboard:

1. **Non-intrusive / background visual & interactive checks (preferred)**
   - **Windows desktop apps (including GPUI / DirectX / wgpu)**: Prefer the
     `sidehand` MCP server (or `npx -y sidehand` CLI). Launch the app on an
     isolated hidden desktop (`launch --isolated`) so it never appears on the
     user's screen or steals focus/cursor, capture via `capture window`
     (`PrintWindow`), locate controls via `tree` (native UIA) or `ocr` /
     `@x,y` point refs (custom-drawn GPUI/canvas apps), drive clicks/typing
     via `act` (without `--allow-foreground`), and finish with
     `isolated close`.
   - **Web UI**: Use a headless browser (e.g., Playwright in headless mode) to
     drive clicks, typing, resizes, and capture screenshots completely in the
     background.
   - **GPUI / native apps with headless or harness support**: Use headless /
     offscreen rendering, snapshot tests, or in-app test harnesses / control
     hooks (e.g., GPUI `VisualTestAppContext` or live MCP commands + offscreen
     screenshot) so neither window focus nor input devices are taken.
   - **Linux / WSL2 GUI apps**: Run inside a virtual display (`Xvfb`) with
     virtual input/capture tools so nothing pops up on the user's screen.
   - Always inspect every captured PNG directly with your file-reading tool.
2. **Live window screenshot only (minimal disruption)**
   - When no background render path exists, launch the app briefly to capture
     the window to a temporary PNG and inspect it, then close it promptly
     without taking over mouse/keyboard input.
3. **Desktop Computer Use (`windows-mcp`, etc. — ask user first)**
   - Because desktop computer-use takes over the user's physical mouse cursor
     and keyboard focus, **always ask the user for confirmation before starting
     it** (unless the user explicitly asked for live computer-use testing in
     this turn).
   - Once approved, actively exercise the changed UI: click buttons, open
     dialogs/menus, type into inputs, toggle themes/modes, resize the window
     (including minimum width/height), and inspect every screenshot.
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
- **Interactive behavior**: Controls respond as expected, keyboard navigation
  (Tab / Enter / Space / Esc) works, and dialogs/panels open, scroll, and
  dismiss cleanly.

## 3. Share screenshots in the chat log

- Save verification screenshots **outside** the repository working tree in a
  persistent location so they never dirty `git status` and remain viewable
  later in chat history (for example, your session scratch/artifact directory
  or `~/.cache/gui-visual-check/<YYYYMMDD-HHMMSS>-<label>.png`).
- Attach or embed the key verification screenshots in your final reply so the
  user can review them directly in the chat log:
  - In clients that render local images via Markdown (such as T3 Code), embed
    them with absolute paths: `![brief description](/abs/path/to/shot.png)`.
  - In text-only terminals, include the absolute file path so the user can open
    it quickly.
- Include brief captions noting what each screenshot verifies (e.g., light/dark,
  narrow window, dialog open).

## 4. Clean up

- Close any app window or background process you launched solely for
  verification before ending your turn (e.g., run `isolated close` when using
  `sidehand`), unless the user asked to leave it open.
- Keep the screenshots saved outside the repo that you attached to the chat log
  so the links stay valid; remove only stray temporary files inside the
  repository working tree.
