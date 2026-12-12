#!/bin/bash

# Learnings
# always use dollar - otherwise it is just text
# (( always use this for calculation ))
# C style for loops are faster
#
# My first code on bash
first=$1

echo "Number for which we are calculating fibonacci - ${first}"

a=0
b=1

for (( i=0; i<$first; i++ )); do
    f=$(( a + b ))
    a=$b
    b=$f
done

echo "Fibonacci after $first iteration is: $f"
