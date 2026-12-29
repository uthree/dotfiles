#!/bin/sh
DOTPATH="${DOTPATH:-$HOME/.dotfiles}"

entries="\
	.bashrc \
	.bash_profile \
	.zshrc \
	.zprofile \
	.zshrc.d \
	.config/alacritty \
	.config/helix \
	.config/starship.toml \
	.config/zellij \
	.config/git/ignore \
	.vimrc \
"

# generate symlinks
echo "generating symlinks..."
for f in $entries; do
	echo "	$f"
	parent_dir=$(dirname "$HOME/$f")
	if [ ! -e "$parent_dir" ]; then
		mkdir -p "$parent_dir"
	fi
	ln -snfv "$DOTPATH/$f" "$HOME/$f"
done

# claude code reads its global instructions from ~/.claude
echo "	.claude/CLAUDE.md"
mkdir -p "$HOME/.claude"
ln -snfv "$DOTPATH/AGENTS.md" "$HOME/.claude/CLAUDE.md"

# codex reads its global instructions from ~/.codex
echo "	.codex/AGENTS.md"
mkdir -p "$HOME/.codex"
ln -snfv "$DOTPATH/AGENTS.md" "$HOME/.codex/AGENTS.md"

# gemini cli and antigravity read their global instructions from ~/.gemini
echo "	.gemini/GEMINI.md"
mkdir -p "$HOME/.gemini"
ln -snfv "$DOTPATH/AGENTS.md" "$HOME/.gemini/GEMINI.md"

# shared agent skills (Codex / Gemini CLI, Claude Code, Antigravity)
for skill_dir in "$DOTPATH"/skills/*; do
	[ -d "$skill_dir" ] || continue
	skill=$(basename "$skill_dir")
	for target_root in "$HOME/.agents/skills" "$HOME/.claude/skills" "$HOME/.gemini/config/skills"; do
		echo "	${target_root#"$HOME/"}/$skill"
		mkdir -p "$target_root"
		ln -snfv "$skill_dir" "$target_root/$skill"
	done
done

# cargo config enables sccache globally (including coding agents and
# non-interactive shells). Only link it when sccache is installed, otherwise
# rustc-wrapper = "sccache" would break Cargo. Leave an existing non-symlink
# config alone so per-machine settings (such as a custom linker) are not lost.
cargo_src="$DOTPATH/.config/cargo/config.toml"
cargo_dst="$HOME/.cargo/config.toml"
if [ -f "$cargo_src" ]; then
	if command -v sccache > /dev/null 2>&1; then
		if [ -e "$cargo_dst" ] && [ ! -L "$cargo_dst" ]; then
			echo "	.cargo/config.toml (skipped: existing file is not a symlink)"
		else
			echo "	.cargo/config.toml"
			mkdir -p "$HOME/.cargo"
			ln -snfv "$cargo_src" "$cargo_dst"
		fi
	elif [ -L "$cargo_dst" ] && [ "$(readlink "$cargo_dst" 2>/dev/null)" = "$cargo_src" ]; then
		echo "	.cargo/config.toml (removed: sccache is not installed)"
		rm -f "$cargo_dst"
	else
		echo "	.cargo/config.toml (skipped: sccache is not installed)"
	fi
fi
