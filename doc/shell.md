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

## Rust compiler cache

When `sccache` is installed, both installers configure `~/.cargo/config.toml`
from `.config/cargo/config.toml` (linked by `install.sh` on Linux / macOS, and
copied by `install.ps1` on Windows — re-run `install.ps1` after editing it).
If `sccache` is not installed when an installer runs, it skips the file (and
removes a previously managed one) so `rustc-wrapper = "sccache"` cannot break
Cargo. An existing `~/.cargo/config.toml` of your own is left alone.

`.config/cargo/config.toml` sets:

- `build.rustc-wrapper = "sccache"` and `build.incremental = false` (incremental
  compilation must be disabled for sccache to cache Rust compilations)
- `[env] SCCACHE_CACHE_SIZE = "30G"` (without `force`, so an explicit
  `SCCACHE_CACHE_SIZE` environment variable still wins)
- `rustflags = ["-C", "link-arg=/Brepro"]` under
  `cfg(all(target_os = "windows", target_env = "msvc"))`, which makes MSVC link
  metadata deterministic so crates depending on procedural macro DLLs can reuse
  cache entries across clean builds when the remaining inputs and paths are
  unchanged

Because these live in `~/.cargo/config.toml`, they apply even when Cargo runs
from coding agents, `sh -c`, `cmd.exe`, or `powershell -NoProfile`. The zsh and
PowerShell profiles also set `RUSTC_WRAPPER=sccache`, `SCCACHE_CACHE_SIZE=30G`,
and `CARGO_INCREMENTAL=0` when `sccache` is on `PATH` and the variables are
unset, covering shells before the installer is re-run.

To bypass `sccache` for a single Cargo command, pass
`--config "build.rustc-wrapper=''"` (on POSIX shells `RUSTC_WRAPPER=""` also
works; in PowerShell assigning `""` deletes the environment variable instead of
setting an empty value).

Run `sccache --show-stats` in the same execution environment as the build to see
cache hits. Cargo can reuse its own existing build outputs without calling
sccache, so an unchanged build may leave the counters unchanged. Final binaries
and procedural macro crates that invoke the linker are not cacheable.

Explicit `RUSTFLAGS` or `CARGO_ENCODED_RUSTFLAGS` override the Windows MSVC
target flags. When using `--target` or `build.target`, Cargo does not pass
target flags to host build scripts or procedural macros, so `/Brepro` does not
make those host DLLs deterministic in that case.
