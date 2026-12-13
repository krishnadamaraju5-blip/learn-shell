# while IFS= read -r line; do
#     echo "$line"
# done < "filename.txt"


#!/bin/bash

while IFS= read -r line;
do
    echo $line
done < 02-conversation.sh