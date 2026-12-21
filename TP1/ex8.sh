#!/bin/bash
info=$(id)
IFS="=("
set -- $info
echo "votre uid est: $2" 
