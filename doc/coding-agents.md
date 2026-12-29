# Coding agents and scripts

## Codex configuration

`~/.codex/config.toml` is managed by hand and is not installed from this
repository. The Codex app rewrites that file as it runs, keeping the model,
plugins, marketplaces, MCP servers, trusted projects and the computer-use
allowlist in it, so a copy installed from here would overwrite all of that on
every run of the installer.

Settings worth applying by hand on a new machine:

```toml
sandbox_mode = "danger-full-access"   # Windows; disables the command sandbox
approval_policy = "on-request"
approvals_reviewer = "auto_review"

[agents]
default_subagent_reasoning_effort = "medium"
```

Explicit spawn overrides take precedence over the subagent default. Select
**Custom (config.toml)** in the desktop app's permissions menu to use these
settings; **Approve for me** selects the workspace-write sandbox regardless of
the configured sandbox default.

## Shared instructions

The repository keeps the shared coding instructions in the root `AGENTS.md`.

Claude Code reads `~/.claude/CLAUDE.md` in every project. `install.sh` symlinks
it to the root `AGENTS.md`, and on Windows `install.ps1` writes a
`~/.claude/CLAUDE.md` that imports `AGENTS.md` with `@path`.

Codex reads `~/.codex/AGENTS.md` in every project. `install.sh` symlinks it to
the root `AGENTS.md`. Codex cannot import another file from it, so on Windows
`install.ps1` writes a copy instead: run `auto_install.ps1` after a change to
bring it up to date. An `AGENTS.md` of your own there is left alone unless
`-Force` is given.

Gemini CLI and Antigravity both read `~/.gemini/GEMINI.md` in every project.
`install.sh` symlinks it to the root `AGENTS.md`. Because Gemini CLI (`@path`)
and Antigravity (`@[label](path)`) use different include syntaxes, `install.ps1`
writes a generated copy on Windows instead, updated in the same way as
`~/.codex/AGENTS.md`. A `GEMINI.md` of your own there is left alone unless
`-Force` is given.

Shared skills under `skills/` (such as `miloa-records`) are linked into
`~/.agents/skills/` (Codex / Gemini CLI), `~/.claude/skills/` (Claude Code), and
`~/.gemini/config/skills/` (Antigravity) by both installers.

zsh reads `.zshrc` only for interactive shells, but PowerShell runs `$PROFILE`
for `-Command` / `-File` runs as well — which is exactly how coding agents,
scripts and CI invoke it.

Left alone they would get `rm` as "send to the recycle bin", `ls` as eza text instead
of objects (so `ls | Measure-Object` counts 0), `mkdir` returning nothing, `cd`
as zoxide (a missing path stops being an error), plus the loading banner on
stdout.

## PowerShell

`profile.ps1` decides once whether the session is interactive
(`Test-DotfilesInteractiveSession`), and `profile.d/10-*` .. `80-*` bail out when
it is not — the equivalent of `[[ -o interactive ]] || return`.

A session counts as non-interactive when

- `CLAUDECODE`, `AI_AGENT` or `CI` is set, or
- the command line has `-Command` / `-File` / `-EncodedCommand` /
  `-NonInteractive`, or
- the process is not user-interactive.

`00-options.ps1` (PATH, UTF-8, XDG, `$EDITOR`) still loads, since it changes no
command's meaning.

## zsh

- `.zshrc` returns early when `CLAUDECODE`, `AI_AGENT` or `CI` is set. Claude
  Code already runs `unalias -a` over its shell snapshot, but other agents use
  `zsh -ic`.
- `.zprofile` initialises zoxide only for interactive shells, so `zsh -lc 'cd
  ...'` keeps the real `cd`.

Agents that call the shell as `sh -c` / `bash -c` / `zsh -c` were never affected:
zsh reads only `.zshenv` there, and this repository ships none.

## Agent shell (bash on Linux / macOS)

Human interactive sessions stay on `zsh` (Linux / macOS) and PowerShell
(Windows), while coding agents on Linux / macOS are handed a clean `bash` shell
so POSIX/bash-style commands do not trip over zsh-specific behaviour (such as
`nomatch` glob errors or 1-indexed arrays):

- `.bashrc` and `.bash_profile` (linked by `install.sh`) provide a minimal,
  silent bash environment: standard tool `PATH` entries (`~/.local/bin`,
  `~/.cargo/bin`, Homebrew), `sccache` defaults, WSL CUDA `LD_LIBRARY_PATH`,
  and an optional POSIX-compatible `~/.specific.sh` — with no aliases, prompts,
  or stdout banners.
- `.zshrc.d/agents.zsh` wraps agent CLIs (`claude`, `codex`, `gemini`,
  `opencode`, `agy`) launched from zsh so they inherit `SHELL=<bash>` (and
  `CLAUDE_CODE_SHELL=<bash>` for Claude Code) without changing the user's own
  interactive shell.
- When launching agents from a GUI host (such as T3 Code) where the OS login
  shell (`zsh`) is inherited directly, configure Claude Code's shell override
  in `~/.claude/settings.json`:

```json
{
  "env": {
    "CLAUDE_CODE_SHELL": "/bin/bash"
  }
}
```

(Use `/opt/homebrew/bin/bash` on Apple Silicon macOS if Homebrew bash is
installed.)

On Windows, agents keep using PowerShell (and Claude Code's built-in Git Bash)
rather than `cmd.exe`, since PowerShell already skips interactive aliases and
banners for agents while preserving UTF-8 and `PATH`.
