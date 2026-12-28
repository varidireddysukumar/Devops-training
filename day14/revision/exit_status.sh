#!/bin/bash

if [ -f "test.txt" ]
then
   echo "file found"
   exit 0
else
    echo "file not found"
    exit 1
fi
