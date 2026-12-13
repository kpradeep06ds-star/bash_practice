#!/bin/bash

primes(){
    small_x=$(echo "sqrt($1)" | bc )
    # learnt a lot first - bc can be used if installed
    # bc can be used in two different ways using echo with wrapping "sqrt()"
    # or using <<< "Here string" but I have no clue on how it will work, I will try to use it
    # bc -l shouldn't be used here

    if [[ $1 -eq 2 || $1 -eq 3 ]]; then
        echo "true"
    else 
        for ((i = 2; i <= small_x; i++)); do
            # the for i in {1..$small_x} doesn't work -> $small_x must be a number -> otherwise bash interprets this as text
            # this was new to me, another reason that I shold always use c based loops
            if (( $1 % i == 0 )); then
                # learning - > bro , we can't use i inside [[]] why? because it's a text inside [[]]
                # use (( )) while you do math calculation and yes == works perfectly inside (())
                # the double equal is never used inside [[]]
                echo "false"
                return 0 
                # for early exit bash uses exit 0 rather than break, this was something I can't forget
            fi
        done
        echo "true" 
        # once all the loop is done and exit hasn't perfomed true must be returned
    fi
}

echo "Please Enter A Number Between 2 to 100:  "
read -r number

result=$(primes $number)
# Huge learning here double (( )) doesn't work (( )) expects math operations which primes argument is not
# A functional call must be wrapped inside $() always
#

if [[ "$result" == "true" ]]; then
    # always uuse "$result" instead of $result even we are working with [[ ]]
    # In this case it works without "" but it may not in certain cases
    echo "You selected a prime"
else
    echo "You selected a composite"
fi



