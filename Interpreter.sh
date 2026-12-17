#!/bin/bash

evaluate() {
    case "$1" in
        say*)
            if [ "${1:4:1}" == '"' ] && [ "${1:((${#1}-1)):1}" == '"' ]; then #took me like 20 min to figure out bruh
                temp=${1#say}
                echo "${temp:2:((${#temp}-3))}"
            fi ;;
    esac
}

while [ true ]; do
    read -e -p "❯❯❯ " input
    evaluate "$input"
done