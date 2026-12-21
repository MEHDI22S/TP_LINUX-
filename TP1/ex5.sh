#!/bin/bash
#METHODE1
ls -l "$1" | awk '{print "Droits :", $1, "| Taille :", $6}'

#methode2
ligne=$(ls -l "$1")
set -- $ligne
echo "Droits : $1"
echo "Taille : $6"

