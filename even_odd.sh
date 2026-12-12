#!/usr/bin/env bash

even_odd(){

    for arg ; do
        if [[ arg%2 -eq 0 ]]; then
            echo "$arg is even"
        else
            echo "$arg is odd"
        fi
    done

}

even_odd $@
