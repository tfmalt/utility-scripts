# -*- sh -*-
# shellcheck shell=bash
# Config snippet to configure mise (runtime version manager)
# @author Thomas Malt
#

MISE_DATA_DIR="${MISE_DATA_DIR:-$HOME/.local/share/mise}"

if ! envstatus_tool_disabled "mise"; then
  if command -v mise >/dev/null 2>&1; then
    if [ -n "${ZSH_VERSION:-}" ]; then
      eval "$(mise activate zsh)"
    elif [ -n "${BASH_VERSION:-}" ]; then
      eval "$(mise activate bash)"
    fi
  elif [ -d "$MISE_DATA_DIR" ]; then
    if [ -d "$MISE_DATA_DIR/shims" ]; then
      export PATH="$MISE_DATA_DIR/shims:$PATH"
    else
      status_err "mise" "data directory found but shims missing; setup skipped"
    fi
  else
    status_err "mise" "not found; setup skipped"
  fi
fi
