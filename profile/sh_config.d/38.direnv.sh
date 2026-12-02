# -*- sh -*-
# shellcheck shell=bash
# Config snippet to configure direnv (directory-scoped environment variables)
# @author Thomas Malt
#

if ! envstatus_tool_disabled "direnv"; then
  if command -v direnv >/dev/null 2>&1; then
    if [ -n "${ZSH_VERSION:-}" ]; then
      eval "$(direnv hook zsh)"
    elif [ -n "${BASH_VERSION:-}" ]; then
      eval "$(direnv hook bash)"
    fi
  else
    status_err "direnv" "not found; setup skipped"
  fi
fi
