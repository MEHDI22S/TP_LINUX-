#!/bin/bash
tab=()      # On initialise un tableau vide

# 1. On remplit le tableau avec tous les noms d'utilisateurs
while read ligne
do
    tab+=("${ligne%%:*}")
done < passwd_test

# 2. Maintenant que la boucle est finie, on compte le total d'éléments
nb=${#tab[@]}
echo "Nombre total d'utilisateurs : $nb"

# RANDOM % nb donne toujours un chiffre entre 0 et (nb - 1) !
indice=$(( RANDOM % nb ))

# On affiche le contenu de la case tirée au sort
echo "Utilisateur tiré au hasard : ${tab[$indice]}"


