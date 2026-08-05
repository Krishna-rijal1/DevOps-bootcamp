#Write a bash script using Vim editor that checks all the processes running for the current user (USER env var) and prints out the processes in console. Hint: use ps aux command and grep for the user.

#!/bin/bash
ps aux | grep -i "$USER"

#Extend the previous script to ask for a user input for sorting the processes output either by memory or CPU consumption, and print the sorted list.
#!/bin/bash
echo -n "Sort processes by memory or CPU? (m/c): "
read sortby

if [ "$sortby" = "m" ]
then
    ps aux --sort=-%mem | grep -i "$USER"

elif [ "$sortby" = "c" ]
then
    ps aux --sort=-%cpu | grep -i "$USER"

else
    echo "Invalid input. Please enter m for memory or c for CPU."
fi

#Extend the previous script to ask for a user input for sorting the processes output either by memory or CPU consumption, and print the sorted list.



echo -n "would you like to sort process output by memory or cpu? (m/c)"
read sortby
echo -n "how many result do you want to display"
read lines

if ["$sortby" = "m"]
then 
ps aux --sort -rss | grep -i 'whoami' | head -n "$lines"
elif ["$sortby = "c" ]
then 
ps aux --sort -%cpu | grep -i 'whoami'| head -n "$lines"
else
echo "no input provides. EXITING"
fi 





