# Shell configuration

The zsh and PowerShell configurations are deliberately kept in step: the same
aliases, the same trash behaviour, the same prompt.

## Layout

| zsh | PowerShell |
| --- | --- |
| `.zshrc` (loads `~/.zshrc.d/*.zsh`) | `.config/powershell/profile.ps1` (loads `profile.d/*.ps1`) |
| `~/.specific.zsh` | `~/.specific.ps1` |

`~/.specific.zsh` / `~/.specific.ps1` are per-machine and are not tracked here.

| profile.d | zsh counterpart |
| --- | --- |
| `00-options.ps1` | UTF-8 console, XDG variables, `$EDITOR`, PATH |
| `10-os.ps1` | `os.zsh` |
| `20-unix.ps1` | `which` `touch` `mkdir -p` `head` `tail` `grep` `ln -s` `open` `pbcopy` `export` ... |
| `30-alias.ps1` | `alias.zsh` (`:q` `:e` `:o` `reload` `command` `ls` `background`, some git aliases) |
| `40-trash.ps1` | `trash.zsh` (`rm` goes to the recycle bin, `clear-trash-all`) |
| `50-readline.ps1` | `zinit.zsh` (emacs keys, history substring search, autosuggestions, completion menu) |
| `60-starship.ps1` | `starship.zsh` |
| `70-zoxide.ps1` | `.zprofile` |
| `80-fzf.ps1` | the fzf block of `alias.zsh` |

Each block only turns itself on when the tool it wraps is installed, so a
partially installed machine still gets a working shell. Every block from `10-`
onwards is skipped in non-interactive sessions, see
[coding-agents.md](coding-agents.md).

## Trash

`rm` puts its arguments somewhere they can be restored from, instead of
deleting them.

On Windows that is the recycle bin, so Explorer restores a file to where it
came from and Windows decides how long to keep it. `clear-trash-all` empties
the bin.

zsh has no shared trash to hand a path to, so it moves the arguments to
`~/.Trash/` and gives a name that already exists there a numbered suffix rather
than overwriting it. `clear-trash` deletes entries older than 30 days and
`clear-trash-all` empties the directory.

To really delete something: `command rm` (zsh) or `Remove-Item` (PowerShell).

## Miscellaneous

- `DOTFILES_QUIET=1` silences the loading banner.

## Rust compiler cache on Windows

When `sccache` is installed, the PowerShell profile defaults to
`RUSTC_WRAPPER=sccache`, `SCCACHE_CACHE_SIZE=30G`, and `CARGO_INCREMENTAL=0`.
Existing environment overrides are preserved. Incremental compilation must be
disabled for sccache to cache Rust compilations.

These defaults require loading the profile. For shells started with `-NoProfile`,
set the variables explicitly before running Cargo. In Codex, follow the Cargo
execution instructions in `AGENTS.md`.

Run `sccache --show-stats` in the same execution environment as the build to see
cache hits. Cargo can reuse its own existing build outputs without calling
sccache, so an unchanged build may leave the counters unchanged. Final binaries
and procedural macro crates that invoke the linker are not cacheable.

The Windows installer also copies `.config/cargo/config.windows.toml` to
`~/.cargo/config.toml` (run it again after editing the file). It passes `/Brepro` to the linker for Windows MSVC
targets, making link metadata deterministic. This lets crates that depend on
procedural macro DLLs reuse their cache entries after clean builds when the
remaining inputs and paths are unchanged.

Explicit `RUSTFLAGS` or `CARGO_ENCODED_RUSTFLAGS` override these target flags.
When using `--target` or `build.target`, Cargo does not pass target flags to host
build scripts or procedural macros, so this setting does not make those host
DLLs deterministic in that case.
