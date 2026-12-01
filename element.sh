#!/bin/bash
PSQL="psql --username=freecodecamp --dbname=periodic_table -t --no-align -c"

# Check for missing argument
if [[ -z $1 ]]
then
  echo "Please provide an element as an argument."
  exit
fi

# Number means atomic_number, otherwise match symbol or name
if [[ $1 =~ ^[0-9]+$ ]]
then
  CONDITION="e.atomic_number = $1"
else
  CONDITION="e.symbol = '$1' OR e.name = '$1'"
fi

# Look up element in database
RESULT=$($PSQL "SELECT e.atomic_number, e.name, e.symbol, t.type, p.atomic_mass, p.melting_point_celsius, p.boiling_point_celsius FROM elements e JOIN properties p USING(atomic_number) JOIN types t USING(type_id) WHERE $CONDITION")

if [[ -z $RESULT ]]
then
  echo "I could not find that element in the database."
else
  IFS="|" read NUM NAME SYMBOL TYPE MASS MELT BOIL <<< "$RESULT"
  echo "The element with atomic number $NUM is $NAME ($SYMBOL). It's a $TYPE, with a mass of $MASS amu. $NAME has a melting point of $MELT celsius and a boiling point of $BOIL celsius."
fi

# Handles missing argument and unknown elements
# Matches atomic number, symbol, or name
# Prints element details
# Handles missing argument and unknown elements
# Matches atomic number, symbol, or name
# Prints element details
# Handles missing argument and unknown elements
# Matches atomic number, symbol, or name
# Prints element details
# Handles missing argument and unknown elements
# Matches atomic number, symbol, or name
# Prints element details
# Handles missing argument and unknown elements
# Matches atomic number, symbol, or name
# Prints element details
