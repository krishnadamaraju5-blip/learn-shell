#!/bin/bash

source_dir=$1  # Firt arg will be the source dir
days=${2:-14} # Second arg will be any number. If any specific number is not give it will take 14 days as default 
R="\e[31m"
G="\e[32m"
Y="\e[33m"
N="\e[0m"

usuage(){
	echo -e "${R} USUAGE:: $0 [SOURCE_DIR] [days(Optional), default to 14 days)]${N}"
	exit 1
}

#First Step
# Check wheather user has given  source dir as argument or not
#if user did not give the source directory we have to display the message to the user that please give the source directory.
if [ -z "$source_dir" ]; then
    echo "ERROR:: Mission parameters"
    usuage
fi


#Second Step
#Check wheather source directory exists or not

if [ ! -d "$source_dir" ]; then
    echo "${R}ERROR:: $source_dir does not exist${N}"
    exit 1
fi


echo "Scanning files older than $days in $source_dir"
files_to_delete=$(find "$source_dir" -name "*.log" -type f -mtime +$days)

if [ -z "$files_to_delete" ]; then 
    echo "No log files are found older than $days"
	exit 0
fi

# here i am writing while loop the value stored in files_to_delete are 
while IFS= read -r line
do
    echo "File is going to be deleted: $line"
	rm -f $line
	echo "File deleted: $line"
done <<< "$files_to_delete"