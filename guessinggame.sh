function count_files {
    ls -p | grep -v / | wc -l | tr -d ' '
}

num_files=$(count_files)
guess=-1

echo "Welcome to the Guessing Game!"
echo "How many files are in the current directory?"

while [[ $guess -ne $num_files ]]
do
    echo "Enter your guess:"
    read response

    if ! [[ $response =~ ^[0-9]+$ ]]
    then
        echo "Please enter a valid non-negative whole number."
        continue
    fi

    guess=$response

    if [[ $guess -lt $num_files ]]
    then
        echo "Your guess is too low. Try again!"
    elif [[ $guess -gt $num_files ]]
    then
        echo "Your guess is too high. Try again!"
    else
        echo "Congratulations! You guessed correctly: there are $num_files files."
    fi
done