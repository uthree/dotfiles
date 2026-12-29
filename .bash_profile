# Minimal login profile for bash (primarily used by coding agents on Linux/macOS).
# Human interactive sessions use zsh; keep bash free of aliases and stdout noise.
if [ -r "$HOME/.bashrc" ]; then
	. "$HOME/.bashrc"
fi
