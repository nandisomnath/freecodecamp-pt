#!/bin/bash

PSQL="psql --username=freecodecamp --dbname=periodic_table -t --no-align -c"

if [[ -z $1 ]]
then
  echo "Please provide an element as an argument."
else
RESULT=$($PSQL "
  SELECT elements.atomic_number, elements.name, elements.symbol, properties.atomic_mass, 
         properties.melting_point_celsius, properties.boiling_point_celsius, types.type
  FROM elements
  JOIN properties ON elements.atomic_number = properties.atomic_number
  JOIN types ON properties.type_id = types.type_id
  WHERE elements.atomic_number::TEXT='$1'
     OR elements.symbol='$1'
     OR elements.name='$1';
")

  if [[ -z $RESULT ]]
  then
    echo "I could not find that element in the database."
  else
    echo "$RESULT" | while IFS="|" read AN NAME SYMBOL MASS MP BP TYPE
    do
      echo "The element with atomic number $AN is $NAME ($SYMBOL). It's a $TYPE, with a mass of $MASS amu. $NAME has a melting point of $MP celsius and a boiling point of $BP celsius."
    done 
  fi 
fi