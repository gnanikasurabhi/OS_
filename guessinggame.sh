#!/bin/bash

# Function to prompt the user
function prompt_user {
    echo "Guess how many files are in the current directory:"
    read guess
}

# Count actual number of files
actual=$(ls -1 | wc -l)

# Loop until the correct guess
while true; do
    prompt_user
    if [[ $guess -lt $actual ]]; then
        echo "Too low!"
    elif [[ $guess -gt $actual ]]; then
        echo "Too high!"
    else
        echo "🎉 Congratulations! You guessed right."
        break
    fi
done
