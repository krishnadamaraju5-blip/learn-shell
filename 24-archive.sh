#!/bin/bash

source_dir=$1
dest_dir=$2
days=${3:-14}
#if user specifies any number of days that many days old files will be deleted
#If user doesn't specify by default it will be equal to 14 days
R="\e[31m"
G="\e[32m"
Y="\e[33m"
N="\e[0m"

#Second Step: We are checking wheather user has given source directory and destionation directory or not
#If user has not given either source_dir or destination_dir we have written the usuage function to specify to the user.
usage() {
	echo -e "${R}USUAGE:: $0 [SOURCE_DIR] [DEST_DIR] [days(Optional, default to 14 days)]${N}"
	exit 1
}

#So we checked wheather user has given source directory and destination or not
if [ -z "$source_dir"] || [ -z "$dest_dir"]; then
	echo "Either Source or destination directory is missing"
	usage
fi

#Here we have validated or we have checked wheather source directory and destionation directory exists or not.
if [ ! -d "$source_dir" ]; then
	echo "Source Directory: $source_dir does not exist"
	exit 1
fi

if [ ! -d "dest_dir" ]; then
	echo "Destionation Directory: $dest_dir does not exist"
	exit 1
fi

echo "Scanning files older that $days days in $source_dir"
files_to_archive=$(find "$source_dir" -name "*.log" -type f -mtime +$days)

if [ -z "$files_to_archive" ]; then
	echo "No log files found older than 14 days"
	exit 0
fi

timestamp=$(date +%Y-%m-%d-%H-%M-%S)

file_name="$dest_dir/log-$(timestamp).tar.gz"

tar -czf "$file_name" "$source_dir"

if [ $? -ne 0 ]; then
	echo "Log archival is failed"
	exit 1
else
	echo "Logs are archived: $file_name"
	while IFS= read -r line; do
		echo "Files going to be deleted: $line"
		rm -f $line
		echo "File deleted" $line"
	done <<<$files_to_archive
fi
