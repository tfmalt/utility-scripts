# -*- sh -*-
# shellcheck shell=bash
# Config snippet to configure OpenCode CLI and completions

prepend_path_if_dir() {
    local dir="$1"

    if [ -d "$dir" ]; then
        case ":$PATH:" in
            *":$dir:"*) ;;
            *)
                PATH="$dir:$PATH"
                ;;
        esac
    fi
}

prepend_path_if_dir "$HOME/.opencode/bin"
prepend_path_if_dir "$HOME/.local/bin"
prepend_path_if_dir "$HOME/bin"
if [ "$(uname -s)" = "Linux" ]; then
    if [ -x /home/linuxbrew/.linuxbrew/bin/brew ]; then
        prepend_path_if_dir "/home/linuxbrew/.linuxbrew/bin"
    elif command -v brew >/dev/null 2>&1; then
        prepend_path_if_dir "$(brew --prefix)/bin"
    fi
fi

export PATH

setup_opencode_completions() {
    local shell_name completion_script

    if [ -n "${ZSH_VERSION:-}" ]; then
        shell_name=zsh
    elif [ -n "${BASH_VERSION:-}" ]; then
        shell_name=bash
    else
        status_err "opencode" "unknown shell; completion setup skipped"
        return 0
    fi

    if ! completion_script=$(opencode --completions "$shell_name" 2>/dev/null); then
        # OpenCode V1 selects its completion format from the environment.
        completion_script=$(SHELL="$shell_name" ZSH_NAME='' opencode completion 2>/dev/null) || return 0
    fi

    # Both versions mark their generated scripts. Help text must never be sourced.
    [[ "$completion_script" == *"###-begin-opencode-completions-###"* ]] || return 0

    if [ "$shell_name" = zsh ] && ! command -v compdef >/dev/null 2>&1; then
        autoload -Uz compinit
        compinit -i -D || return 0
    fi

    # shellcheck disable=SC1090
    source <(printf '%s\n' "$completion_script")
}

if ! envstatus_tool_disabled "opencode" && command -v opencode >/dev/null 2>&1; then
    setup_opencode_completions
fi
