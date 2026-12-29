# Minimal bash environment for coding agents on Linux / macOS.
# Human interactive sessions stay on zsh (.zshrc / .zprofile).
# Deliberately keeps stdout silent and avoids aliases (rm, ls, cd, cp) so
# automated commands behave predictably.

_dotfiles_prepend_path() {
	[ -d "$1" ] || return 0
	case ":$PATH:" in
		*":$1:"*) ;;
		*) PATH="$1:$PATH" ;;
	esac
}

# Standard user and Homebrew tool directories
_dotfiles_prepend_path "/usr/local/bin"
_dotfiles_prepend_path "/opt/homebrew/sbin"
_dotfiles_prepend_path "/opt/homebrew/bin"
_dotfiles_prepend_path "$HOME/.cargo/bin"
_dotfiles_prepend_path "$HOME/.local/bin"
export PATH
unset -f _dotfiles_prepend_path

# Rust compiler cache (matches .zprofile / .zshrc)
if command -v sccache > /dev/null 2>&1; then
	[ -n "${RUSTC_WRAPPER:-}" ] || export RUSTC_WRAPPER=sccache
	[ -n "${SCCACHE_CACHE_SIZE:-}" ] || export SCCACHE_CACHE_SIZE=30G
	[ -n "${CARGO_INCREMENTAL+x}" ] || export CARGO_INCREMENTAL=0
fi

# CUDA interop under WSL (matches .zshrc.d/os.zsh)
if [ -d "/usr/lib/wsl/lib" ]; then
	case ":${LD_LIBRARY_PATH:-}:" in
		*":/usr/lib/wsl/lib:"*) ;;
		*) export LD_LIBRARY_PATH="/usr/lib/wsl/lib${LD_LIBRARY_PATH:+:$LD_LIBRARY_PATH}" ;;
	esac
fi

# Optional POSIX-compatible per-machine environment overrides (not tracked).
# Do not source ~/.specific.zsh here because it may contain zsh-only syntax.
if [ -r "$HOME/.specific.sh" ]; then
	. "$HOME/.specific.sh"
fi
