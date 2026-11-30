#!/bin/bash

# Checking  the numbers of the parameters
if [ $# -ne 1 ]; then
    echo "Error: At least one parameter is required!" >&2
    exit 1;
fi

# Checking if the given parameters exist
if [ ! -d "$1" ]; then
    echo "Error: The parameter is expected to be directory and exist!" >&2
    echo "Usage: ./run.sh <directory>" >&2
    exit 1;
fi

# Checking if the directory is readable
if [ ! -r "$1" ]; then
    echo "Error: The directory is not readable!" >&2
    exit 1;
fi

# Counting average
totalEntries=0
for i in `grep -E "^Feb" "$1"/* | grep -i 'kernel' | tr -s ' ' | cut -d ' ' -f 2 | sort -n | uniq -c | tr -s ' ' | cut -d ' ' -f 2`
do
    totalEntries=`expr "$totalEntries" + "$i"`
done

echo "`expr "$totalEntries" / 28`" > log.txt

# Max
maxDay=`grep -E "^Feb" "$1"/* | grep -i 'kernel' | tr -s ' ' | cut -d ' ' -f 2 | sort -n | uniq -c | sort -nr | tr -s ' ' | head -n 1 | cut -d ' ' -f 3`
maxCount=`grep -E "^Feb" "$1"/* | grep -i 'kernel' | tr -s ' ' | cut -d ' ' -f 2 | sort -n | uniq -c | sort -nr | tr -s ' ' | head -n 1 | cut -d ' ' -f 2`

echo "$maxDay - $maxCount" >> log.txt

# Min
minDay=`grep -E "^Feb" "$1"/* | grep -i 'kernel' | tr -s ' ' | cut -d ' ' -f 2 | sort -n | uniq -c | sort -n | tr -s ' ' | head -n 1 | cut -d ' ' -f 3`
minCount=`grep -E "^Feb" "$1"/* | grep -i 'kernel' | tr -s ' ' | cut -d ' ' -f 2 | sort -n | uniq -c | sort -n | tr -s ' ' | head -n 1 | cut -d ' ' -f 2`


echo "$minDay - $minCount" >> log.txt