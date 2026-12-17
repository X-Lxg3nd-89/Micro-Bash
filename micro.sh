#!/bin/bash
declare -A vars

typewrite() {
    for (( i=0 ; i<${#1}-1 ; i++ )); do
        temp=${1:i:1}
        echo -n "$temp"
        sleep ${2:-0.08}
    done
    echo
}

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
        len*)
            if [[ "${1:4:1}" == '"' && "${1:((${#1}-1)):1}" == '"' ]]; then 
                length=$((${#token[1]}-2))
                echo "$length" 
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
            if [[ ${token[2]} =~ ^[0-9]+$ ]]; then
                value=$(( ${token[2]} ${token[3]} ${token[4]} ))
                vars["${token[0]}"]="$value"
            elif [[ ${token[2]} =~ [^0-9]+$ ]]; then
                var1=${vars[${token[2]}]}
                var2=${vars[${token[4]}]}
                value=$(( $var1 ${token[3]} $var2 ))
                vars["${token[0]}"]="$value"
                echo "saved ${token[0]} as $value"
            else
                echo "Not Supported."
            fi
            ;;
        quit) exit 0 
            ;;
        help) 
            echo " Available Commands:
    1. 'say' - print a string. --eg: say \"Hello World!\" 
    2. 'calc' - perform arithmetic calculations --eg: calc 2*3-7    [ Do not include spaces inbetweeen numbers ]
    3. assign variable --eg: a = 10 OR let a = 10 [ Space inbetween characters is required. ]
    4. variable arithmetic --eg: 
        >>> a = 10
        >>> b = 20
        >>> c = a + b
        >>> say c
        30

    You can do any sort of operation, not limited to addition. ----> c = a * b  [ Space inbetween each term is required. ]
    5. 'len' - Find the length of a string --eg: len "Hello" 
    6. 'quit' - exit the shell.
    7. 'help' - you're here. " ;;
        *) echo "Invalid Input: Command not found." ;;
    esac
}

typewrite "Welcome to Micro Bash! It is inspired by the python Interactive mode." "0.05"
typewrite "Type 'help' for the available commands!" 

while [[ true ]]; do
    read -e -p "❯❯❯ " input
    if [[ -z "$input" ]]; then
        continue
    else
        evaluate "$input"
    fi
done