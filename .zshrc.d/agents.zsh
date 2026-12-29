# Keep interactive human sessions on zsh, while handing coding agent CLIs
# a clean bash shell via SHELL (and CLAUDE_CODE_SHELL for Claude Code).
# This avoids zsh-specific pitfalls (such as nomatch glob failures and
# 1-indexed arrays) when agents run POSIX/bash-style commands.
if [[ "$OSTYPE" != "msys"* && "$OSTYPE" != "cygwin"* ]]; then
	_dotfiles_agent_bash=""
	if [[ -x "/opt/homebrew/bin/bash" ]]; then
		_dotfiles_agent_bash="/opt/homebrew/bin/bash"
	elif command -v bash > /dev/null 2>&1; then
		_dotfiles_agent_bash="$(command -v bash)"
	fi

	if [[ -n "$_dotfiles_agent_bash" ]]; then
		claude() {
			SHELL="$_dotfiles_agent_bash" CLAUDE_CODE_SHELL="$_dotfiles_agent_bash" command claude "$@"
		}
		codex() {
			SHELL="$_dotfiles_agent_bash" command codex "$@"
		}
		gemini() {
			SHELL="$_dotfiles_agent_bash" command gemini "$@"
		}
		opencode() {
			SHELL="$_dotfiles_agent_bash" command opencode "$@"
		}
		agy() {
			SHELL="$_dotfiles_agent_bash" command agy "$@"
		}
	fi
fi
