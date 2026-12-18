#!/bin/bash
declare -A vars
#ANSI colours
R=$'\033[0;31m'
G=$'\033[1;32m'
Y=$'\033[0;33m'
B=$'\033[0;34m'
BB=$'\033[1;34m'
RE=$'\033[0m'

typewrite() {
    for (( i=0 ; i<${#1}-1 ; i++ )); do
        temp=${1:i:1}
        echo -n "$temp"
        sleep ${2:-0.08}
    done
    echo
}

evaluate() {
    one=${1//=/ = }
    one=${one//+/ + }
    one=${one//-/ - }
    one=${one//\*/ * }
    one=${one//\// / }
    read -ra token <<< "$one"
    if [[ "$1" == "#"* ]]; then return; fi
    case "$1" in
        print*)
            echo "${R} Use 'say' not 'print' ${RE}" ;;
        say*)
            if [[ "${one:4:1}" == '"' && "${one:((${#one}-1)):1}" == '"' ]]; then 
                temp=${1#say}
                echo "${B}${temp:2:((${#temp}-3))}"
            elif [[ -v "vars[${token[1]}]" ]]; then 
                echo "${B}${vars[${token[1]}]}"
            else
                echo "${Y}built-in print function. Use---> say \"string\" or variable, if defined.${RE}"
            fi ;;
        len*)
            if [[ $1 == "len" ]];then
                echo "${Y}built-in function to find length of a string. Use---> len \"string\"${RE}"
            fi
            if [[ "${one:4:1}" == '"' && "${one:((${#one}-1)):1}" == '"' ]]; then 
                length=$((${#token[1]}-2))
                echo "$length" 
                fi ;;
        calc*)
            if [[ $1 == "calc" ]];then
                echo "${Y}built-in arithmetic function. Use: calc (int)(op)(int) --eg: calc 2*3 OR calc 3*56+912-729 ${RE}"
            else
                num=${1:5:${#1}}
                ans=$((num))
                echo "${B}$ans"
            fi ;;
        let*)
            if [[ $1 == "let" ]];then
                echo "${Y}built-in function to assign a variable. Use---> let x = 5 OR you can directly assign by >>> x = 5 ${RE}"
            else
                vars["${token[1]}"]="${token[3]}" #assign
                echo "${B}saved ${token[1]} as ${vars[${token[1]}]}" #read & output
            fi ;;
        *=*)
            if [[ ${token[2]} =~ ^[0-9]+$ ]]; then
                value=$(( ${token[2]} ${token[3]} ${token[4]} ))
                vars["${token[0]}"]="$value"
            elif [[ ${token[2]} =~ [^0-9]+$ ]]; then
                var1=${vars[${token[2]}]}
                var2=${vars[${token[4]}]}
                value=$(( $var1 ${token[3]} $var2 ))
                vars["${token[0]}"]="$value"
            else
                echo "Not Supported."
            fi
            ;;
        quit*) exit 0 
            ;;
        clear*)
            clear ;;
        help*) 
            echo "${B} Available Commands:
    1. 'say' - print a string. --eg: say \"Hello World!\" 
    2. 'calc' - perform arithmetic calculations --eg: calc 2*3-7    [ Do not include spaces inbetweeen numbers ]
    3. assign variable --eg: a=10 OR >>> let a=10   [ Space inbetween characters is tolerable. ]
    4. variable arithmetic --eg: 
        >>> a = 10
        >>> b = 20
        >>> c = a + b
        >>> say c
        30

    You can do any sort of operation, not limited to addition. ----> c=a*b  [ Space inbetween each term is also fine. ]
    5. 'len' - Find the length of a string --eg: len "Hello" 
    6. 'quit' - exit the shell.
    7. 'help' - you're here. ${RE}" ;;
        *) echo "${R}Invalid Input: Command not found.${RE}" ;;
    esac
}


if [[ "$1" == "write" ]]; then
    typewrite "${G}Welcome to Micro Bash ${BB}Script${G}!" "0.01"
    typewrite "Start typing! do you need all available commands listed? (y/n): " "0.01"
    read -n 1 -p "(y/n)" command
    if [[ $command == "y" ]]; then
        echo
        echo "${RE}-----------------------------------------------------------------------------------------------------------------"
        echo "${B}Available Commands:

        ${BB}To start typing, press i once. ${B}

        1. say \"string\"  [prints the string]
        2. let var = num ---> let x = 10
        3. calc (num)(op)(num) ---> calc 2*3+4  [prints the output]
        4. var = 2*3+4
        5. var = var1+var2 ---> 
        a=10
        b=20
        c=a*b
        6. say var ---> say c  [prints value of c]
        7. len "string" [print length of a string]
        
        ${BB}To exit vim, press esc and type---> :wq 
        You file will be saved. To run it, do---> ./micro.sh your_file_name.mb ${RE}"
    fi
    echo
    echo "${RE}------------------------------------------------------------------------------------------------------------------"
    echo
    read -p "Create a file name: " file_name
    file="${file_name}.mb"
    
    vim "$file"

elif [[ -z "$1" ]]; then
    typewrite "${G}Welcome to Micro Bash! It is inspired by the python Interactive mode." "0.04"
    typewrite "Type ${BB}'help'${G} for the available commands!" "0.04"

    echo "${R}For Hosted Demo testing, Script mode cant be tested due to not being able to install vim on the linux VM. To test out the Script mode, please head out to the Github repo and run the code given in it.${RE}"

    while [[ true ]]; do
        read -e -p "${G}❯❯❯ ${RE}" input
        if [[ -z "$input" ]]; then
            continue
        else
            evaluate "$input"
        fi
    done
else
    file=$1
    while IFS= read -r line; do
        evaluate "$line"
    done < "$file"
fi

