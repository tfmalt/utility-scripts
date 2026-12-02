# -*- sh -*-
# shellcheck shell=bash
# @author Thomas Malt
#

#only run if shell is zsh

if envstatus_tool_disabled "oh-my-zsh"; then
  :
elif [ -n "${ZSH_VERSION:-}" ] && [ -d "$HOME/.oh-my-zsh" ]; then

  export ZSH="$HOME/.oh-my-zsh"

  # Starship owns the prompt; Oh My Zsh only provides plugins and utilities.
  ZSH_THEME=""

  # Uncomment the following line to use case-sensitive completion.
  CASE_SENSITIVE="true"

  # Uncomment the following line to use hyphen-insensitive completion.
  # Case-sensitive completion must be off. _ and - will be interchangeable.
  # HYPHEN_INSENSITIVE="true"

  # Uncomment the following line to disable bi-weekly auto-update checks.
  # DISABLE_AUTO_UPDATE="true"

  # Uncomment the following line to change how often to auto-update (in days).
  # export UPDATE_ZSH_DAYS=13

  # Uncomment the following line to disable colors in ls.
  # DISABLE_LS_COLORS="true"

  # Uncomment the following line to disable auto-setting terminal title.
  # DISABLE_AUTO_TITLE="true"

  # Uncomment the following line to enable command auto-correction.
  # ENABLE_CORRECTION="true"

  # Uncomment the following line to display red dots whilst waiting for
  # completion.
  COMPLETION_WAITING_DOTS="true"

  # Uncomment the following line if you want to disable marking untracked files
  # under VCS as dirty. This makes repository status check for large repositories
  # much, much faster.
  DISABLE_UNTRACKED_FILES_DIRTY="true"

  # Uncomment the following line if you want to change the command execution time
  # stamp shown in the history command output.
  # You can set one of the optional three formats:
  # "mm/dd/yyyy"|"dd.mm.yyyy"|"yyyy-mm-dd"
  # or set a custom format using the strftime function format specifications,
  # see 'man strftime' for details.

  HIST_STAMP="yyyy-mm-dd"
  ZSH_DISABLE_COMPFIX=true
  # Keep only integrations that provide substantial shell behavior. Other
  # aliases and completions live in tracked profile snippets.
  plugins=(
    git
    docker
    brew
    vi-mode
  )

  if [[ "$(uname -s)" == "Darwin" ]]; then
    plugins+=(macos)
  fi

  source "$ZSH/oh-my-zsh.sh"

elif [ -n "${ZSH_VERSION:-}" ]; then
  status_err "oh-my-zsh" "not found at $HOME/.oh-my-zsh; setup skipped"
fi
