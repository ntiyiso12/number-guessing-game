# Number Guessing Game

A simple number guessing game in Bash with PostgreSQL database to track user statistics.

## Usage

```bash
./number_guess.sh
```

Enter your username, then guess the secret number between 1 and 1000.

## Database Setup

The script uses a PostgreSQL database called `number_guess` to store:
- User accounts (username)
- Game records (number of guesses per game)
