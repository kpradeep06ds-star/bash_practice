#!/bin/bash

# declare -> immediately calculates as defined as integer unlike normal assignment, here are examples
#

declare -i x
x=5*2 # would be saved as 10
y=5*2 # would be saved as text: 5x2

echo $x
echo $y

# ()
m=$(( 5* 2 )) # solving a math or calculation requires (()) a double parenthesis
# You can't use calculation without $ symbol in front in above statement
# n=(5*2) # this doesn't work
n=$(ls) # this is command substituation
# <(ls) # process substitution
# Process substitution is very important and useful
# for example - 2 files can be compared using diff
# but using comm we can provide two pipelines with unique lines
# process substitution also gives very useful information <(ls) for example: it talks about the process which is running the ls
# you can't access it directly as it is a reference but good to know 
# This is still an area where I am struggling
echo $m
printf "%s\n" $n
