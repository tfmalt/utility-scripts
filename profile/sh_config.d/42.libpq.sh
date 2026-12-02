# -*- sh -*-
# shellcheck shell=bash
# Add Homebrew's libpq client tools to PATH when available.

if ! envstatus_tool_disabled "homebrew" && command -v brew >/dev/null 2>&1; then
    LIBPQ_PREFIX="$(brew --prefix libpq 2>/dev/null || true)"
    if [ -n "$LIBPQ_PREFIX" ]; then
        prepend_path_if_dir "$LIBPQ_PREFIX/bin"
    fi
    unset LIBPQ_PREFIX
fi

export PATH
