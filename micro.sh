#!/bin/bash
declare -A vars

evaluate() {
    read -ra tokens <<< "$1" #tokenize the sentence
    case "$1" in
        say*)
            if [[ "${1:4:1}" == '"' && "${1:((${#1}-1)):1}" == '"' ]]; then 
                temp=${1#say}
                echo "${temp:2:((${#temp}-3))}"
            elif [[ -v "vars[${tokens[1]}]" ]]; then 
                echo "${vars[${tokens[1]}]}"
            fi ;;
        calc*)
            ans=$(( ${tokens[1]} ${tokens[2]} ${tokens[3]} ))
            echo "$ans"
            ;; 
        let*)
            vars["${tokens[1]}"]="${tokens[3]}"
            echo "saved ${vars[${tokens[1]}]}"
            ;;
    esac
}

while [[ true ]]; do
    read -e -p "❯❯❯ " input
    evaluate "$input"
done