!/bin/bash
# ==============================================================================
# Exercice 12 : lsrep
# Objectif : Demander une liste de répertoires et afficher le contenu de chacun
# ==============================================================================

# 1. Demander la saisie à l'utilisateur sur la même ligne (option -n)
#echo -n "Entrer une suite de repertoires : "

# 2. Lire toute la ligne tapée au clavier et la stocker dans le panier "reps"
#read reps

# 3. Parcourir la liste mot par mot avec la boucle "for"
#    - "reps" (avec s) = toute la liste saisie (ex: ". .. /bin")
#    - "rep" (sans s)  = un seul répertoire traité à chaque tour de boucle
#    - IMPORTANT : Pas de guillemets autour de $reps pour que Bash découpe aux espaces

#!/bin/bash
echo -n "Entrer une suite de repertoire : "
read reps
for rep in $reps
do
echo "=== Contenue de $rep ==="
ls "$rep"
done