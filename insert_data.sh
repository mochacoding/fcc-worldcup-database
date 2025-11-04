#! /bin/bash

if [[ $1 == "test" ]]
then
  PSQL="psql --username=postgres --dbname=worldcuptest -t --no-align -c"
else
  PSQL="psql --username=freecodecamp --dbname=worldcup -t --no-align -c"
fi

# Do not change code above this line. Use the PSQL variable above to query your database.

$PSQL "TRUNCATE TABLE games, teams RESTART IDENTITY;"

tail -n +2 games.csv | while IFS="," read YEAR ROUND WINNER OPPONENT WIN_GOALS OPP_GOALS
do 
#Get the Winner ID
WIN_ID=$($PSQL "SELECT team_id FROM teams WHERE name='$WINNER'")
#add it if it doesn't exist
if [[ -z $WIN_ID ]]
then 
$PSQL "INSERT INTO teams(name) VALUES('$WINNER')"
fi
WIN_ID=$($PSQL "SELECT team_id FROM teams WHERE name='$WINNER'")
#Get the Opponent ID
OPP_ID=$($PSQL "SELECT team_id FROM teams WHERE name='$OPPONENT'")
if [[ -z $OPP_ID ]]
then
$PSQL "INSERT INTO teams(name) VALUES('$OPPONENT')"
fi
OPP_ID=$($PSQL "SELECT team_id FROM teams WHERE name='$OPPONENT'")

$PSQL "INSERT INTO games(year, round, winner_id, opponent_id, winner_goals, opponent_goals) VALUES($YEAR, '$ROUND', $WIN_ID, $OPP_ID, $WIN_GOALS, $OPP_GOALS);"
done