#!/bin/bash
# This script resets the number_guess database for testing purposes

echo "Resetting number_guess database..."

psql --username=freecodecamp --dbname=number_guess -c "
TRUNCATE TABLE games;
DELETE FROM users;
ALTER SEQUENCE users_user_id_seq RESTART WITH 1;
ALTER SEQUENCE games_game_id_seq RESTART WITH 1;
"

echo "Database reset complete!"
