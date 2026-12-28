#!/bin/bash

filename="$1"

if [ -f "$filename" ]
then
    echo "File exists: $filename"
else
    echo "File does not exist: $filename"
fi
