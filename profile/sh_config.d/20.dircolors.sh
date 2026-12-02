# -*- sh -*-
# shellcheck shell=bash
# Linux and MacOS specific setup
# Configuring dircolors
case $(uname) in
    Linux)
        if command -v dircolors >/dev/null 2>&1 && [ -r "$HOME/.dircolors/dircolors.256dark" ]; then
            eval "$(dircolors -b "$HOME/.dircolors/dircolors.256dark")"
        fi
        alias ls="ls --color=auto"
        ;;
    Darwin)
        export LSCOLORS=exGxcxdxbxefedabafacad
        ;;
esac
