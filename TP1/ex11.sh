#!/bin/bash
#$toutlesutils
#1)a:
while read ligne
do
 echo "${ligne%%:*}"
done < passwd_test # /etc/passwd

#1)b:
while read ligne
do
nom="${ligne%%:*}"
reste="${ligne#*:}"
reste="${reste#*:}"
uid="${reste%%:*}"
  echo "$nom : $uid"
 done < passwd_test 


#2)
#basenom(supprimer tout ce qui se trouve à gauche jusqu'au dernier / ) en /toto/tata/tutu affiche tutu

#!/bin/bash
echo "${1##*/}"

#basenom1(en /toto/tata/tutu/prog.c .c  en supprime dabord tout a gauche comme avant et aussi le 2 eme arguments a droite que lon supprime)
nom="${1##*/}"
echo "${nom%$2}"

