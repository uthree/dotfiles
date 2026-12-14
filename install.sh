#!/bin/sh
DOTPATH="${DOTPATH:-$HOME/.dotfiles}"

entries="\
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
