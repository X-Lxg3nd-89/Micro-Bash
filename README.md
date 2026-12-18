# Micro BASH

A Tiny programming language built entirely using Bash and can run in two modes: Interactive mode and script mode.


## Interactive Mode

![alt text](images/image.png)

- Inspired by the Python Shell.
- Run it by `./micro.sh`
- Single line prompt mode where each line will give its output when enter key pressed, if any.
- Currently has 8 built-in functions:
    - **say**: print a string or variable
    - **calc**: calculate an arithmetic operation and print it
    - **len**: prints the length of an inputted string
    - **let**: assign a variable a value
    - **var = a*b**: Re-assign a variable with an arithmetic operation
    - **clear**: Clears the shell
    - **quit**: Kills the program
    - **help**: List out all the available commands
    - (simply typing the function name without param prints that function's purpose)


## Script Mode

![alt text](images/image2.png)

- Based on Python Script Mode
- Run it by `./micro.sh write`
- Multi-line coding area where you can utilise the built in functions listed above.
- Powered by vim.
- To start typing, press **i** once.

![alt text](images/image3.png)

- To save and exit the file after coding, press esc to leave from **INSERT** mode and type `:wq` and press Enter. The file will be saved to your git folder. 
- To Run the saved file, `./micro.sh your_file_name.mb`


## How to run it

**Requirements**
    - Bash 4.0+
    - vim

Run this in your terminal:

``` 
git clone https://github.com/X-Lxg3nd-89/Micro-Bash.git
cd Micro-Bash
chmod +x micro.sh
./micro.sh
```

- Install **vim** for the Script Mode:
 `sudo apt install vim`

## Note & What i learned

- Please use all the functions as depicted and intended. The software is not completely fool proof and will throw errors if the user types in something not intended.

With this project, I was able to learn a LOT of things. This is my day 4 of learning bash and making this interpreter helped me understand bash much better, correct the mistakes i was always making (always forget the $) and overall improve my coding efficiency and to use not so basic more advanced functions. I wish to improve more and take on more challenging tasks.
