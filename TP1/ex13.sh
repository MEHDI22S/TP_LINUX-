#!/bin/bash

#!/bin/bash
# ==============================================================================
# Exercice 13 (Partie 1) : tirage_flash
# Objectif : Tirer 6 entiers différents compris entre 1 et 49
# ==============================================================================

tirage=" "      # Chaîne qui stocke les numéros tirés entourés d'espaces (ex: " 12 5 ")
compteur=0      # Compte combien de numéros différents on a déjà trouvés

# Tant qu'on n'a pas 6 numéros (-lt signifie "Less Than" = strictement inférieur à)
while [ $compteur -lt 6 ]
do
    # RANDOM donne un entier entre 0 et 32767.
    # % 49 donne le reste de la division par 49 (entre 0 et 48), + 1 ramène entre 1 et 49.
    nb=$(( RANDOM % 49 + 1 ))

    # Vérifier si " $nb " n'est PAS (!=) déjà dans la chaîne "$tirage"
    # Les espaces autour de $nb évitent de confondre "2" avec "12" ou "25"
    if [[ "$tirage" != *" $nb "* ]]
    then
        tirage="$tirage$nb "              # On ajoute le nouveau numéro à la liste
        compteur=$(( compteur + 1 ))      # On incrémente le compteur de 1
    fi
done

# Affiche les 6 numéros sur une seule ligne (sans guillemets pour nettoyer les espaces de début/fin)
echo $tirage


# Exercice 13 (Partie 2) : factiter
# Objectif : Calculer N! de façon itérative (avec une boucle while)
#!/bin/bash
fact=1
i=1
while [ $i -le $1 ]
do
fact=$(( fact * i))
i=$(( i+1 ))
done 
echo "$fact"

#!/bin/bash
# Exercice 13 (Partie 3) : factrecur
# Objectif : Calculer N! de façon récursive (le script s'appelle lui-même via $0)


# 1. Cas d'arrêt : si N est égal à 0, 0! = 1
if [ "$1" -eq 0 ]
then
    echo "1"
else
    # 2. Cas général : N! = N * (N - 1)!
    prec=$(( $1 - 1 ))              # On calcule N - 1
    res_prec=$( "$0" $prec )        # Le script s'appelle lui-même ($0) avec N - 1
    echo $(( $1 * res_prec ))       # On multiplie N par le résultat de (N - 1)!
fi



