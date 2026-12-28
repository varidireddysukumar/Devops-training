#!/bin/bash

for number in {1..5}
do 
    if [ "$number" -eq 3 ]
    then
        break
    fi
    echo "$number"
done

