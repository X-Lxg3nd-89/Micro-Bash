#!/bin/bash
declare -A vars

evaluate() {
    read -ra token <<< "$1" #tokenize the sentence
    case "$1" in
        say*)
            if [[ "${1:4:1}" == '"' && "${1:((${#1}-1)):1}" == '"' ]]; then 
                temp=${1#say}
                echo "${temp:2:((${#temp}-3))}"
            elif [[ -v "vars[${token[1]}]" ]]; then 
                echo "${vars[${token[1]}]}"
            fi ;;
        calc*)
            ans=$(( ${token[1]} ${token[2]} ${token[3]} ))
            echo "$ans"
            ;; 
        let*)
            vars["${token[1]}"]="${token[3]}"
            echo "saved ${vars[${token[1]}]}"
            ;;
        *=*)
            if [[ ${token[2]} =~ ^[0-9] ]]; then
                value=$((${token[2]}))
                vars["${token[0]}"]="$value"
                echo "ans ${vars[${token[0]}]}" 
            else
                var1=${vars[${token[2]}]}
                var2=${vars[${token[4]}]}
                value=$(( $var1 ${token[3]} $var2 ))
                echo "saved ${token[0]} as $value"
            fi
            ;;
    esac
}

while [[ true ]]; do
    read -e -p "❯❯❯ " input
    evaluate "$input"
done