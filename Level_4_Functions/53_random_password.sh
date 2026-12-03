#!/bin/bash
generate_password() {
    local length=${1:-16}
    if ! [[ "$length" =~ ^[0-9]+$ ]] || (( length < 8 || length > 128 )); then
        echo "Length must be between 8 and 128." >&2
        return 1
    fi
    tr -dc 'A-Za-z0-9!@#%+=' </dev/urandom | head -c "$length"
    echo
}
read -rp "Password length (8-128, default 16): " length
generate_password "${length:-16}"
