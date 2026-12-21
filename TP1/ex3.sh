#1er methode

#!/bin/bash
#$ nbmots
echo -n "Entrer une suite de mots : "
read mots
nb=$(echo "$mots" | wc -w)
echo "$nb=> $nb mots ont été saisis "


#2 eme methode 
