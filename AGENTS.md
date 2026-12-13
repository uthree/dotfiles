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

## Git

- On feature branches and worktrees, commit work in logical units without
  waiting to be asked once the relevant checks pass, so progress is not lost if
  a session fails.
- On the default branch (`main` / `master`), do not commit automatically; ask
  the user first unless they explicitly asked to commit.
- Stage only the files you intentionally changed; do not sweep unrelated dirty
  or untracked files into a commit.
- Create new commits rather than amending or rewriting history.
- Do not run `git push` unless the user asks for it.

## Work records (miloa)

- Keep a record in miloa (through its MCP tools) of investigations, changes, and
  experiments. Decide for yourself when a record is worth writing, and write it
  without waiting for the user's approval. If the miloa MCP server is not
  connected in the current environment, skip this and carry on.
- Three tags hold the knowledge: `作業記録` (one piece of work, kept as evidence),
  `まとめ` (a living survey of one purpose, built on records and sources) and
  `文献` (one external source). The descriptions that `list_tags` prints for a tag
  and its fields say how to fill them in; follow them.
- Before starting a non-trivial investigation, search miloa so the same ground is
  not covered twice: `まとめ` first, then `作業記録` and `文献`, then the web. Do this
  as well whenever you search the web for existing literature or prior art.
- Entry bodies cannot be searched through MCP, and search results cut them short;
  only titles, tags, and fields can be searched. Put what a reader should see
  first into `結論` (`現在の結論` in a `まとめ`), and the words worth searching for
  into `キーワード`.
- Write entries in Japanese, and write the Japanese through the `yomiyasu` skill
  where it is available: draft the text, then let the skill refine it, so a record
  reads naturally instead of reading like machine output. Treat this as the skill
  being asked for by name.
- Record what failed as well as what worked. Approaches that did not work, and
  why, are the most valuable part of a record: they are left in neither the code
  nor the git history.
- Do not record what the code or `git log` already says, or work that a single
  command settled.

### 作業記録

- Write one entry per topic (one question, or one change), never one per session.
  Append to the existing record when the work continues the same question; start
  a new one when the question or the hypothesis changes.
- Create the `リポジトリ` entry when it does not exist yet, and put the agent with
  its model name and version into `記録者` (for example `Claude Code` + `Opus 5`).
- The title is derived from `見出し`, so do not write one. Put 何をしたか there in
  about 40 characters, without the repository name, and leave the results to
  `結論`.
- Structure the body as 背景 / 分かったこと / 試して駄目だったこと / 次にやるなら.
- When the work settles what an earlier record left open, set that record's `状態`
  to 別記録で決着 and point it at the new one.
- Set `まとめ` when a matching one exists. Leave `反映済み` unset until the `まとめ`
  takes the record in, and set it back to false when the record grows afterwards.

### まとめ and 文献

- Write a `まとめ` when a purpose reaches its third record, or after a survey of
  literature. Keep one per purpose and update it; never write one per session.
- Read the whole body of every record and source you draw on (`get_entry`), not
  the excerpt in the search results. Point the records at the `まとめ` and link
  them from its body.
- Structure the body as 現在の理解 / 効いたこと / 効かなかったこと / 食い違いと未解決 /
  次に調べるなら / 根拠にした記録と文献, and name the record or source behind each
  finding. Say where the sources disagree, and what nobody has verified.
- Before the session ends, bring the records you wrote into their `まとめ`, then set
  `反映済み` and `更新日`.
- A `まとめ` is rewritten, not appended to. Work a new record into the section it
  belongs to, and change what it overturns: a change that was adopted moves to
  効いたこと, an open point it settles leaves 食い違いと未解決, a step that was carried
  out leaves 次に調べるなら. Do not add a dated section or put the newest result on
  top: the order of events is what the records are for.
- `現在の結論` answers `問い` as it stands today, in one to three sentences. Do not
  replace it with the latest change. 現在の理解 opens with the same answer, then
  says what is in use now (the adopted design and defaults, and whether the code
  is on main or only on a branch) and how results are judged.
- Keep 次に調べるなら one numbered list in order of priority.
- Leave the detail in the records: a `まとめ` carries the finding, the number that
  decides it, and the pointer. When the body before the list of sources passes
  about 6,000 characters, or about ten records have gone in since it was last
  read as a whole, reread it and rewrite it; split it when it has come to answer
  two questions.
- A sentence saying what was checked against the code carries the date of the
  check. Check again or delete it when you update the `まとめ`.
- Make a `文献` entry for each external source a `まとめ` cites. Say in it what the
  source is and is not good for, and how much of it was read.

### Attachments

- Attach media where it makes an entry easier to read. Upload it with
  `create_upload_link` and place the directive it returns in the body.
- Attach a chart when three or more values are compared or followed over time, and
  say in one sentence what it shows.
- When an ear decided something, attach the sounds that were compared (MP3), and
  state the conditions each was made under. For a blind test, record which label
  was which once it is over.
- Use the directive `create_upload_link` returns for the file (`::image`,
  `::audio`, `::video`, `::pdf`, `::file`). Put a chart or spectrogram beside
  attached sounds, so the entry can be read without listening.
- Attach before the files are lost: renders and figures usually sit in build
  output that gets cleaned up. Do not attach secrets, or material whose license
  does not allow it.

### Designing tags

- Reach for a title derive in any tag you design yourself, the way `作業記録`
  does, so that titles are not typed by hand. Keep what a field or a tag already
  shows out of the derive, though: a prefix such as `[auris-studio]` takes up
  the start of a title that a list view cuts short, and hides the part that
  tells entries apart. Put something from a field in the derive only when the
  title needs it to be told apart. Two things to know: a derive replaces the
  title completely, so the hand-written part needs a field of its own; and an
  empty reference still leaves the text around it behind (`[] …`), so make the
  fields a derive reads required.

## Python

- As a rule, use a `uv` virtual environment when working with Python.
- Write tests using `pytest` and check code quality using `ruff` before commiting.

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
- When compiling Rust from Codex, run outside the sandbox and set
  `CARGO_INCREMENTAL=0` in the command environment.
- Before running Cargo, when `sccache` is available, set
  `RUSTC_WRAPPER=sccache` and `SCCACHE_CACHE_SIZE=30G` in the command environment
  if they are unset. Do not rely on an interactive shell profile to set them.
  On Windows, use sccache 0.20.0 or newer: with Cargo 1.100 and later, older
  releases make rustc's command line exceed the Windows length limit (os error
  206).
