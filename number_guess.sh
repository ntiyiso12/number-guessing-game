#!/bin/bash

# Database connection variable for executing SQL queries
PSQL="psql --username=freecodecamp --dbname=number_guess -t --no-align -c"

# Generate random secret number between 1 and 1000
SECRET_NUMBER=$((RANDOM % 1000 + 1))

# Initialize guess counter
GUESSES=0

# Prompt user for their username
echo "Enter your username:"
read USERNAME

# Check if username exists in database
USER_ID=$($PSQL "SELECT user_id FROM users WHERE username = '$USERNAME'")

# If user is new, display welcome message and insert into database
if [[ -z $USER_ID ]]; then
  echo "Welcome, $USERNAME! It looks like this is your first time here."
  $PSQL "INSERT INTO users (username) VALUES ('$USERNAME')" > /dev/null
  USER_ID=$($PSQL "SELECT user_id FROM users WHERE username = '$USERNAME'")
else
  # If returning user, display statistics
  GAMES_PLAYED=$($PSQL "SELECT COUNT(*) FROM games WHERE user_id = $USER_ID")
  BEST_GAME=$($PSQL "SELECT MIN(guesses) FROM games WHERE user_id = $USER_ID")
  echo "Welcome back, $USERNAME! You have played $GAMES_PLAYED games, and your best game took $BEST_GAME guesses."
fi

# Game loop - continue until the secret number is guessed
echo "Guess the secret number between 1 and 1000:"
while true; do
  read GUESS || break
  
  # Validate that input is an integer
  if ! [[ $GUESS =~ ^-?[0-9]+$ ]]; then
    echo "That is not an integer, guess again:"
    continue
  fi
  
  # Increment guess counter
  ((GUESSES++))
  
  # Provide feedback and check if guess is correct
  if (( GUESS < SECRET_NUMBER )); then
    echo "It's higher than that, guess again:"
  elif (( GUESS > SECRET_NUMBER )); then
    echo "It's lower than that, guess again:"
  else
    # User guessed correctly - display result and record in database
    echo "You guessed it in $GUESSES tries. The secret number was $SECRET_NUMBER. Nice job!"
    $PSQL "INSERT INTO games (user_id, guesses) VALUES ($USER_ID, $GUESSES)" > /dev/null
    break
  fi
done
