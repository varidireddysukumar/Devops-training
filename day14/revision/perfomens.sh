

#!/bin/bash

read -p "enter score: " score

if [ "$score" -ge 60 ]
then
   echo "exclent"
elif [ "$score" -ge 50 ]
then
   echo "good"
elif [ "$score" -ge 40 ]
then
   echo "avg"
else
   echo "needs score"
fi
