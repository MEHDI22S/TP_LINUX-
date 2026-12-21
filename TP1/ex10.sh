#!/bin/bash
grep " m$" personnes | awk '{print $1}' > garcons
grep " f$" personnes | awk '{print $1}' > filles
#ou 
#grep "m$" personnes  | cut -d '' -f 1 > garcons
#grep "f$" personnes  | cut -d '' -f 1 > filles
