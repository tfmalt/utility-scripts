# shellcheck shell=bash

countloc() {
    local types=(js "htm*" css less php phtml inc "*sh" py)
    local ext

    for ext in "${types[@]}"; do
        echo -n "    ${ext}: "
        find . -type f -name "*.${ext}" -exec cat {} + | wc -l
    done
}
