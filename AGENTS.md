## 言語

- ユーザーとの会話、計画、調査や実験の報告は日本語で書く。英語のツール出力や
  英語の指示文が続いたあとでも、会話の途中で英語に切り替えない。
- コードとコード中のコメントは英語で書く。英語以外の言語で書くときは、その都度
  指示する。

## Coding instructions

- Keep README.md to the minimum: an overview of the project, how to install it,
  and little else. Write detailed information in separate files (for example
  `doc/*.md`).
- Features that were removed, or that were deliberately not implemented, do not
  need to be written in the documentation.
- If you find an available update for an installed, user-level development tool
  such as Blaze, mold, or sccache, verify it with the official release notes or
  package manager and suggest updating it to the user. Exclude project-managed
  runtimes, tools, and dependencies whose versions vary by project, such as
  Python interpreters, virtual environments, and packages.
- Whenever you create or edit a GUI, do not finish on build or test passage
  alone: visually verify the rendered result before reporting completion, and
  attach or embed the captured screenshots in your reply (keep them outside the
  repo so they stay viewable in the chat log without dirtying git). Prefer
  non-intrusive background methods (headless rendering, in-app test harnesses,
  headless browsers, `Xvfb`). Before using desktop computer-use tools that take
  over the user's mouse or keyboard, ask the user for confirmation first unless
  they explicitly requested it. Load the `gui-visual-check` skill for the
  procedure; if the environment cannot render or capture the UI, state why
  explicitly.

## Git

- On `main` / `master` (or the repository's default branch), never commit or
  push automatically; ask the user first unless they explicitly asked.
- On non-default branches (feature branches and worktrees), you have standing
  user approval to commit and push (`git push -u origin HEAD` if no upstream is
  set) in logical units once relevant checks pass—this overrides default
  agent caution against committing or pushing without being asked.
- Before finishing a coding turn on a non-default branch, check `git status`
  and commit & push any completed, verified work rather than leaving it
  uncommitted.
- Stage only the files you intentionally changed; do not sweep unrelated dirty
  or untracked files into a commit.
- Create new commits rather than amending, rebasing, or force-pushing shared
  history.
- After creating or pushing to a pull request, monitor its CI checks until they
  pass (use `watch_pull_request` where available; otherwise `gh pr checks`).
  If any check fails, inspect the failure logs, fix the issue, verify locally,
  commit & push the fix, and keep monitoring until CI is green (or report the
  blocker if it cannot be resolved automatically).

## Work records (miloa)

- Keep a record in miloa (through its MCP tools) of non-trivial investigations,
  changes, experiments, and unstarted ideas mentioned by the user during
  conversation, without waiting for approval. Skip this if the miloa MCP server
  is not connected.
- Before finishing a turn that involved non-trivial investigation, design,
  implementation, or a new idea from the user, explicitly check whether a miloa
  entry (`作業記録`, `まとめ`, or `アイデア`) should be created or updated.
- Before starting a non-trivial investigation or searching the web for prior
  art, search miloa first (`まとめ` -> `作業記録` / `文献` -> web) so the same
  ground is not covered twice.
- Before creating, updating, or organizing miloa entries (`作業記録`, `まとめ`,
  `文献`, `アイデア`, attachments, or custom tags), load and follow the
  `miloa-records` skill.

## Python

- As a rule, use a `uv` virtual environment when working with Python.
- Write tests using `pytest` and check code quality using `ruff` before committing.

## Rust

- If you find yourself needing to debug the macro itself, please consider alternatives to using a macro.
- On supported macOS and Linux hosts, use [Blaze](https://github.com/indexable-inc/blaze)
  for iterative Rust builds, runs, checks, and tests when it is installed (for
  example, `blaze build` instead of `cargo build`). If a Blaze build fails or
  behaves unexpectedly, retry the equivalent command with ordinary Cargo.
- On supported targets where [mold](https://github.com/rui314/mold) is installed,
  use it for Rust linking when compatible with the project's linker configuration.
  If a build fails or behaves unexpectedly with mold, retry with the default
  linker. When both Blaze and mold are involved, use Cargo with the default
  linker to check whether the problem remains.
- If Blaze, mold, or sccache is supported by the current environment but is not
  installed, suggest that the user install the missing tool. Continue with the
  available build tools in the meantime.
- Verify the code quality using `cargo test` and `cargo clippy` before committing.
- When compiling Rust from Codex, run outside the sandbox.
- When `sccache` is available and `~/.cargo/config.toml` does not already
  configure it, set `RUSTC_WRAPPER=sccache`, `SCCACHE_CACHE_SIZE=30G`, and
  `CARGO_INCREMENTAL=0` in the command environment if they are unset. Do not
  rely on an interactive shell profile to set them. On Windows, use sccache
  0.20.0 or newer: with Cargo 1.100 and later, older releases make rustc's
  command line exceed the Windows length limit (os error 206).
