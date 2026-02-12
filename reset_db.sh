#!/bin/bash
# This script resets the number_guess database for testing purposes

echo "Resetting number_guess database..."

psql --username=freecodecamp --dbname=number_guess -c "
TRUNCATE TABLE users CASCADE RESTART IDENTITY;
"

echo "Database reset complete!"
