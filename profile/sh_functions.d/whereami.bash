# shellcheck shell=bash

whereami() {
    local domain
    domain=$(hostname -f | sed -n -e 's/^.*\.\(.*\..*\)$/\1/p')
    echo "$domain"
}
