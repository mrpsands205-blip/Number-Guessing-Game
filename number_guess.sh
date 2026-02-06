#!/bin/bash

# PSQL variable for querying the database
PSQL="psql --username=freecodecamp --dbname=number_guess -t --no-align -c"

echo "Enter your username:"
read USERNAME

# 1. Check if user exists
USER_ID=$($PSQL "SELECT user_id FROM users WHERE username = '$USERNAME'")

if [[ -z $USER_ID ]]
then
  # New User logic
  echo "Welcome, $USERNAME! It looks like this is your first time here."
  INSERT_USER_RESULT=$($PSQL "INSERT INTO users(username) VALUES('$USERNAME')")
  USER_ID=$($PSQL "SELECT user_id FROM users WHERE username = '$USERNAME'")
else
  # Existing User logic
  GAMES_PLAYED=$($PSQL "SELECT games_played FROM users WHERE user_id = '$USER_ID'")
  BEST_GAME=$($PSQL "SELECT best_game FROM users WHERE user_id = '$USER_ID'")
  echo "Welcome back, $USERNAME! You have played $GAMES_PLAYED games, and your best game took $BEST_GAME guesses."
fi

# 2. Game Logic
SECRET_NUMBER=$(( RANDOM % 1000 + 1 ))
GUESS_COUNT=0

echo "Guess the secret number between 1 and 1000:"

GUESS_LOOP() {
  read GUESS

  # Check if input is an integer
  if [[ ! $GUESS =~ ^[0-9]+$ ]]
  then
    echo "That is not an integer, guess again:"
    GUESS_LOOP
  else
    ((GUESS_COUNT++))

    if [[ $GUESS -eq $SECRET_NUMBER ]]
    then
      # --- WINNER ---
      echo "You guessed it in $GUESS_COUNT tries. The secret number was $SECRET_NUMBER. Nice job!"
      
      # Update user stats
      UPDATE_GAMES=$($PSQL "UPDATE users SET games_played = games_played + 1 WHERE user_id = $USER_ID")
      
      # Update best game if it's the first game or a new personal best
      if [[ -z $BEST_GAME || $GUESS_COUNT -lt $BEST_GAME ]]
      then
        UPDATE_BEST=$($PSQL "UPDATE users SET best_game = $GUESS_COUNT WHERE user_id = $USER_ID")
      fi
    elif [[ $GUESS -gt $SECRET_NUMBER ]]
    then
      echo "It's lower than that, guess again:"
      GUESS_LOOP
    else
      echo "It's higher than that, guess again:"
      GUESS_LOOP
    fi
  fi
}

GUESS_LOOP

# Random number generation (1-1000)
SECRET_NUMBER=$(( $RANDOM % 1000 + 1 ))
# v1.1
# refactor next
# final check
# finished
