# shellcheck shell=bash

git-checkout-date() {
    if [ -z "${1:-}" ]; then
        echo "Usage: git-checkout-date <date> [<branch>]"
        return 1
    fi

    local branch="${2:-}"
    local checksum

    if [ -z "$branch" ]; then
        branch=$(git rev-parse --abbrev-ref HEAD) || return 1
    fi
    [ -z "$branch" ] && return 1

    checksum=$(git rev-list -n 1 --before="$1" "$branch") || return 1
    [ -z "$checksum" ] && return 1

    echo "input: $1 $branch $checksum"
    git checkout "$checksum"
}
