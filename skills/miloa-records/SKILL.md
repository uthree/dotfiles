---
name: miloa-records
description: >-
  Rules for writing, updating, and organizing work records (`作業記録`),
  surveys (`まとめ`), external sources (`文献`), ideas (`アイデア`),
  attachments, and composable tags in miloa via MCP. Load this skill whenever
  creating, updating, or structuring miloa entries, or designing a new miloa tag.
---

# miloa Work Records

Follow these rules whenever you search, write, update, or organize entries in
miloa through its MCP tools. If the miloa MCP server is not connected in the
current environment, skip miloa operations and carry on.

## Tag architecture (composable small tags)

miloa supports attaching multiple tags to a single entry. Prefer composing small,
single-purpose tags over packing many fields into one tag:

- **Core knowledge tags** (root):
  - `作業記録` — one piece of completed or ongoing work, kept as evidence.
  - `まとめ` — a living survey of one purpose, built on records and sources.
  - `文献` — one external source.
  - `アイデア` — an unstarted idea or concept mentioned in conversation.
- **Activity tags** (`作業種別` folder, combinable): `調査`, `実験`, `変更`, `環境構築`.
- **Source type tags** (`文献種別` folder, combinable): `論文`, `データセット`, `モデル`, `実装`, `記事`.
- **State tags** (`状態` folder — attach **only** when non-default, remove once resolved):
  - Default for `作業記録` is done; attach `未解決`, `保留`, or `別記録で決着` only when applicable.
  - Attach `未反映` when a `作業記録` belongs to a `まとめ` but has not yet been folded into it; remove `未反映` once folded in (and re-add it if the record grows later).
  - Default for `まとめ` is ongoing; attach `落着` when settled or `要見直し` when it needs a rewrite.
  - For `アイデア`, attach `検討中` while exploring or `見送り` (with `理由`) when declined.
- **Cross-cutting metadata tags** (`メタ` folder):
  - `検索語` (`キーワード`) — shared searchable terms across all knowledge tags.
  - `AI記録` (`エージェント` + `モデル`) — agent and model that wrote or last updated the entry (use canonical names: `Claude Code`, `Codex`, `Antigravity`, `その他`; e.g., `Opus 5.6`, `GPT-6.3 Astra`, `Gemini 4 Neon`).

Always call `list_tags` first to confirm exact tag paths and field names.

## General rules

- Keep a record in miloa (through its MCP tools) of investigations, changes,
  experiments, and unstarted ideas. Decide for yourself when a record is worth
  writing, and write it without waiting for the user's approval.
- Before finishing a turn with non-trivial work or an unstarted idea from the
  user, check whether an entry should be created or updated.
- Before starting a non-trivial investigation, search miloa so the same ground is
  not covered twice: `まとめ` first, then `作業記録` and `文献`, then the web. Do this
  as well whenever you search the web for existing literature or prior art.
- Entry bodies cannot be searched through MCP, and search results cut them short;
  only titles, tags, and fields can be searched. Put what a reader should see
  first into `結論` (`現在の結論` in a `まとめ`, `概要` in an `アイデア`), and put
  searchable terms into `検索語::キーワード`.
- Set the entry's standard `title` directly (no redundant `見出し` / `題名`
  fields). Keep titles concise (~40 characters, without the repository name).
- Write entries in Japanese, and write the Japanese through the `yomiyasu` skill
  where it is available: draft the text, then let the skill refine it, so a record
  reads naturally instead of reading like machine output. Treat this as the skill
  being asked for by name.
- Record what failed as well as what worked. Approaches that did not work, and
  why, are the most valuable part of a record: they are left in neither the code
  nor the git history.
- Do not record what the code or `git log` already says, or work that a single
  command settled.

## 作業記録

- Write one entry per topic (one question, or one change), never one per session.
  Append to the existing record when the work continues the same question; start
  a new one when the question or the hypothesis changes.
- Create the `リポジトリ` entry when it does not exist yet.
- Combine `作業記録` with one or more `作業種別` tags (`調査`, `実験`, `変更`, `環境構築`),
  plus `検索語` and `AI記録`.
- Put 何をしたか in `title` (~40 chars, without repo name), and leave results to
  `作業記録::結論`.
- Structure the body as 背景 / 分かったこと / 試して駄目だったこと / 次にやるなら.
- Attach `状態` tags only when non-default (`未解決`, `保留`). When work settles
  an earlier unresolved record, remove `未解決` from it and attach `別記録で決着`
  pointing to the new record.
- Set `作業記録::まとめ` when a matching survey exists, and attach `未反映` until
  the `まとめ` takes the record in.

## アイデア

- When the user mentions an unstarted idea, feature concept, or future direction
  during conversation (e.g. "〜したら面白いかも", "今後〜を作りたい"), capture it
  with `アイデア` (plus `検索語` and `AI記録` as helpful) and briefly tell the user
  it was noted. Do not put tasks you are implementing right now here; those belong
  in `作業記録`.
- Keep it lightweight: concise `title`, 1–2 sentences in `アイデア::概要`, optional
  `アイデア::対象` (leave empty if no repository exists yet), and a short body
  structured as きっかけ / できたら嬉しいこと / 懸念・前提.
- When an idea moves to implementation or investigation, either add `作業記録` /
  `実験` / `調査` directly to the same entry to evolve it in place, or link the new
  record from the body. If declined, attach `見送り` with `理由`.

## まとめ and 文献

- Write a `まとめ` when a purpose reaches its third record, or after a survey of
  literature. Keep one per purpose and update it; never write one per session.
- Read the whole body of every record and source you draw on (`get_entry`), not
  the excerpt in the search results. Point the records at the `まとめ` and link
  them from its body.
- Structure the body as 現在の理解 / 効いたこと / 効かなかったこと / 食い違いと未解決 /
  次に調べるなら / 根拠にした記録と文献, and name the record or source behind each
  finding. Say where the sources disagree, and what nobody has verified.
- Before the session ends, bring the records you wrote into their `まとめ`, remove
  `未反映` from those records, and update `まとめ::更新日` (and `AI記録`).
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
- Make a `文献` entry for each external source a `まとめ` cites, combined with the
  matching `文献種別` tag(s) (`論文`, `データセット`, `モデル`, `実装`, `記事`) and `検索語`.
  Say in it what the source is and is not good for, and how much of it was read.

## Attachments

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

## Designing tags

- Prefer composing small tags (0–3 fields each) over adding many fields to one
  tag. Represent non-default states as tags you add and remove rather than enum
  fields filled with a default on every entry.
- Use the entry's standard `title` unless you genuinely need to synthesize a
  title from multiple fields via `title_template`. Never duplicate `title` into
  a standalone `見出し` / `題名` field solely for an identity derive.
- When you do use `title_template`, keep prefixes that a column or tag already
  shows out of the derive, and make every referenced field required so empty
  references do not leave stray punctuation behind.
