#!/bin/bash
d=$(date | tr -d ',')
set -- $d
echo $3

#methode2 
date  | awk -F '[ ,]+' '{print $3}'
