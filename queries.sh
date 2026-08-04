#! /bin/bash

PSQL="psql --username=freecodecamp --dbname=worldcup --no-align --tuples-only -c"

# Do not change code above this line. Use the PSQL variable above to query your database.

echo -e "\nTotal number of goals in all games from winning teams:"
WINNER_GOALS="$($PSQL "SELECT SUM(winner_goals) FROM games")"
echo "$WINNER_GOALS"

echo -e "\nTotal number of goals in all games from both teams combined:"
TOTAL_GOALS="$($PSQL "SELECT SUM(winner_goals + opponent_goals) FROM games")"
echo "$TOTAL_GOALS"

echo -e "\nAverage number of goals in all games from the winning teams:"
AVERAGE_WIN="$($PSQL "SELECT AVG(winner_goals) FROM games")"
echo "$AVERAGE_WIN"

echo -e "\nAverage number of goals in all games from the winning teams rounded to two decimal places:"
AVERAGE2="$($PSQL "SELECT ROUND(AVG(winner_goals)::numeric, 2) FROM games")"
echo "$AVERAGE2"

echo -e "\nAverage number of goals in all games from both teams:"
AVERAGE="$($PSQL "SELECT AVG(winner_goals + opponent_goals) FROM games")"
echo "$AVERAGE"

echo -e "\nMost goals scored in a single game by one team:"
MAX_GOALS="$($PSQL "SELECT MAX(winner_goals) from games")"
echo "$MAX_GOALS"

echo -e "\nNumber of games where the winning team scored more than two goals:"
CONTICINO="$($PSQL "SELECT COUNT(game_id) FROM games WHERE (winner_goals > 2)")"
echo "$CONTICINO"

echo -e "\nWinner of the 2018 tournament team name:"
vincitore="$($PSQL "SELECT name FROM teams JOIN games ON teams.team_id = games.winner_id WHERE (year = 2018) AND (round = 'Final') ORDER BY year")"
echo "$vincitore"

echo -e "\nList of teams who played in the 2014 'Eighth-Final' round:"
ottavi="$($PSQL "SELECT DISTINCT name 
    FROM teams JOIN games ON teams.team_id = games.winner_id OR teams.team_id = games.opponent_id  
    WHERE (year=2014) AND (round ='Eighth-Final') ORDER BY name")"
echo "$ottavi"

echo -e "\nList of unique winning team names in the whole data set:"
vincenti="$($PSQL "SELECT DISTINCT name FROM teams JOIN games ON teams.team_id = games.winner_id ORDER BY name")"
echo "$vincenti"

echo -e "\nYear and team name of all the champions:"
vincitori="$($PSQL "SELECT year, name FROM teams JOIN games ON teams.team_id = games.winner_id WHERE (round = 'Final') ORDER BY year")"
echo "$vincitori"

echo -e "\nList of teams that start with 'Co':"
FILTRO="$($PSQL "SELECT name FROM teams WHERE (name LIKE 'Co%') ORDER BY name")"
echo "$FILTRO"