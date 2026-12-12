#!/bin/bash
declare -A freq
declare -a top3

numbers=()
# numbers is just an array hence () not associated array just an index based array
# IFS is set to blank while is strange in bash there are tons of command in the same while statement can be put
# read -r is a command to read something from stdin or some file into a variable - line in this case
# line is being redirected from input.txt note strangely it's not part of while but outside the while
# which makes you believe that all until done can be written in a line 
# while loop naturally stops when line ends (EOF, this is the magic of while with -r)
while IFS= read -r line; do
    numbers+=($line) 
done < "input.txt"

# all the numbers are in array
# create an associated array in bash > 4.0 freq values needs to be incremented
# hence freq[$num] is incremented -> this would increase the value by 1
for num in "${numbers[@]}"; do
    ((freq[$num]++))
done


# mapfile is command which can be used here to work with associated array
# here we iterate through all the elements and sort it by separating through tab
# the tab is $'\t' , I got to know in ancii 'C' it convertst to tab had a hardtime in this
# now, for column 2 until 2 we sort it reverse number form, note the 2,2 is important, otherwise the sorting 2, will run for all of the columns
# finally the cut for first field
# all these are stored in sorted_keys
mapfile -t sorted_keys < <(
    for key in "${!freq[@]}"; do
        printf "%s\t%s\n" "$key" "${freq[$key]}"
    done | sort -t $'\t' -k2,2nr | cut -f1
    )

# Now we run through all the commands  and see multiply the first 3 values
top3=(0 1 2)
multiply=1
for i in ${top3[@]}; do 
    echo "${sorted_keys[$i]}"
    (( multiply *= sorted_keys[$i] )) 
done

echo "$multiply"

# the enitre problem can be solved by doing this
 # sort input.txt |
 #    uniq -c |
 #    sort -nr |
 #    head -n 3 |
 #    awk 'BEGIN {p=1} {p *= $2} END {print p}'
# sort input.txt | uniq -c| sort -nr | tail -n3 | awk 'BEGIN {p=1} {p *= } END {print p}'
