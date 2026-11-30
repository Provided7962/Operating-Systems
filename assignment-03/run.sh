#!/bin/bash

# Checking  the numbers of the parameters
if [ $# -ne 1 ]; then
    echo "Error: Exactly one parameter is required!" >&2
    echo "Usage: ./run.sh <directory>" >&2
    exit 1;
fi

# Checking if the given parameters exist
if [ ! -d "$1" ]; then
    echo "Error: The parameter is expected to be directory and exist!" >&2
    echo "Usage: ./run.sh <directory>" >&2
    exit 1;
fi

# Checking if the directory is readable
if [ ! -r "$1" ] || [ ! -x "$1" ]; then
    echo "Error: The directory is not readable!" >&2
    echo "Usage: ./run.sh <directory>" >&2
    exit 1;
fi

dailyLogs=""
for file in `ls "$1"/syslog* 2>/dev/null | grep -v '\.gz$'`
do
    if [ -f "$file" ]; then
        dailyLogs="$dailyLogs
`grep -E "^Feb" "$file" | grep -i 'kernel:'`"
    fi
done

dailyData=`echo "$dailyLogs" | grep -i 'kernel' | tr -s ' ' | cut -d ' ' -f 2 | sort -n | uniq -c | sort -nr | tr -s ' '`

> log.txt

if [ -z "$dailyData" ]; then
    exit 0
fi

# Counting average
totalEntries=0
position=0
firstRun="false"
maxCount=0
maxDay=0
minCount=0
minDay=0
for i in $dailyData
do
    # Distinguish between days and counts
    if [ "$position" -eq 0 ]; then
        count="$i"
        position=1
        totalEntries=`expr "$totalEntries" + "$count"`
    else
        day="$i"
        position=0

        if [ "$firstRun" == "false" ]; then
            maxCount="$count"
            maxDay="$day"
        else
            minDay="$day"
            minCount="$count"
        fi

        firstRun="true"
    fi
done

echo "`expr "$totalEntries" / 28`" > log.txt
echo "$minDay - $minCount" >> log.txt
echo "$maxDay - $maxCount" >> log.txt