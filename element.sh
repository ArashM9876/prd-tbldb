#!/bin/bash
PSQL="psql --username=freecodecamp --dbname=periodic_table --no-align --tuples-only -c"

if [[ -z $1 ]]
then
  echo "Please provide an element as an argument."
  exit
fi

if [[ $1 =~ ^[0-9]+$ ]]
then
  ELEMENT=$($PSQL "SELECT * FROM properties INNER JOIN types ON types.type_id = properties.type_id INNER JOIN elements ON elements.atomic_number = properties.atomic_number WHERE properties.atomic_number = $1;")
else
  ELEMENT=$($PSQL "SELECT * FROM properties INNER JOIN types ON types.type_id = properties.type_id INNER JOIN elements ON elements.atomic_number = properties.atomic_number WHERE elements.name = '$1' OR elements.symbol = '$1';")
fi

if [[ -z $ELEMENT ]]
then
  echo "I could not find that element in the database."
else
  echo $ELEMENT | while IFS="|" read ATOMIC_NUMBER MASS MELT BOIL ID ID TYPE ATOMIC_NUMBER SYMBOL NAME
  do
    echo "The element with atomic number $ATOMIC_NUMBER is $NAME ($SYMBOL). It's a $TYPE, with a mass of $MASS amu. $NAME has a melting point of $MELT celsius and a boiling point of $BOIL celsius."
  done 
fi


