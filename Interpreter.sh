#!/bin/bash

evaluate() {
    case "$1" in
        say*)
            if [ "${1:4:1}" == '"' ]; then
                echo "${1#say}" 
            fi ;;
    esac
}

while [ true ]; do
    read -e -p "❯❯❯ " input
    evaluate "$input"
done