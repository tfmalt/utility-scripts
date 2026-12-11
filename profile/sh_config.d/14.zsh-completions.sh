# -*- sh -*-
# shellcheck shell=bash
# Add completion directories before Oh My Zsh initializes compinit.

if [ -n "${ZSH_VERSION:-}" ]; then
  if ! envstatus_tool_disabled "homebrew" && command -v brew >/dev/null 2>&1; then
    ZC_DIR="$(brew --prefix)/share/zsh-completions"
    if [ -d "$ZC_DIR" ]; then
      fpath=("$ZC_DIR" "${fpath[@]}")
    fi
  fi

  if [ -d "$HOME/.zfunc" ]; then
    fpath=("$HOME/.zfunc" "${fpath[@]}")
  fi
fi
