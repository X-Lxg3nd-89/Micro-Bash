#!/bin/bash
declare -A vars

evaluate() {
    case "$1" in
        say*)
            if [ "${1:4:1}" == '"' ] && [ "${1:((${#1}-1)):1}" == '"' ]; then #took me like 30 min to figure out bruh
                temp=${1#say}
                echo "${temp:2:((${#temp}-3))}"
            fi ;;
        calc*)
            read -ra tokens <<< "$1"
            ans=$(( ${tokens[1]} ${tokens[2]} ${tokens[3]} ))
            echo "$ans"
            ;;
        *=*)
            read -ra tokens <<< "$1"
            vars["${tokens[0]}"]="${tokens[2]}"
            echo "${vars[${tokens[0]}]}"

    esac
}

while [ true ]; do
    read -e -p "❯❯❯ " input
    evaluate "$input"
done