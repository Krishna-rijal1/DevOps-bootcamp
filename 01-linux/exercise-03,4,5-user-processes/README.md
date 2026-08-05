#!/bin/bash → tells the system to run the script using the Bash shell
echo -n "Sort by memory or CPU? (m/c): " → displays a question on the same line without moving to a new line
read sortby → takes user input (m or c) and stores it in the variable sortby
echo -n "How many results do you want to display? " → asks the user how many processes to show
read lines → stores the number entered by the user in the variable lines
IF Condition (Memory Sorting)
if [ "$sortby" = "m" ] → checks if user selected memory sorting
ps aux --sort -rss → displays processes sorted by memory usage (highest first)
grep -i \whoami`` → filters processes belonging to the current user
head -n "$lines" → shows only the top N processes based on user input
ELSE IF Condition (CPU Sorting)
elif [ "$sortby" = "c" ] → checks if user selected CPU sorting
ps aux --sort -%cpu → displays processes sorted by CPU usage (highest first)
grep -i \whoami`` → filters only current user processes
head -n "$lines" → limits output to the requested number of lines
 ELSE Condition (Invalid Input)
else → runs if user input is neither m nor c
echo "No input provided. Exiting" → prints error message
fi → ends the if-else block