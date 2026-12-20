# .zprofile runs for every login shell, including the non-interactive ones that
# coding agents and scripts spawn (`zsh -lc ...`). zoxide replaces `cd` with a
# function, so a scripted `cd /missing/path` would silently land somewhere else
# instead of failing. Keep it to interactive shells.
if command -v sccache > /dev/null 2>&1; then
	[[ -n "${RUSTC_WRAPPER:-}" ]] || export RUSTC_WRAPPER=sccache
	[[ -n "${SCCACHE_CACHE_SIZE:-}" ]] || export SCCACHE_CACHE_SIZE=30G
	[[ -n "${CARGO_INCREMENTAL+x}" ]] || export CARGO_INCREMENTAL=0
fi

[[ -o interactive ]] || return

# zoxide
if type zoxide &> /dev/null; then
    eval "$(zoxide init zsh --cmd cd)"
fi
