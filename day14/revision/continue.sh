#!/bin/bash
for number in {1..5}
do
    if [ "$number" -eq 3 ]
    then
        continue
    fi
    echo "$number"
done
 
