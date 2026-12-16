#!/usr/bin/env bash

# Folder where the script is, so the cron always find the files (cron don't know in which folder it is)
dir_script="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# Create a variable of the files that will be used
file_habits="$dir_script/habits.txt"
file_register="$dir_script/register.csv"
file_alerts="$dir_script/alerts.txt"

# Minutes without doing the habit to make an alert, ${1:-5} it's the first argument, if empty use 5
minutes_limit="${1:-5}"
now=$(date +%s)

# Stop the script if there are no habits or no register file, exit 0 it's end without error
[[ -s "$file_habits" && -f "$file_register" ]] || exit 0

# Read the file of habits, one habit per line, and save in the variable 'habit'
while IFS= read -r habit; do
    # Remove the \r in the end of the name, it's only for files made in Windows
    habit="${habit%$'\r'}"

    # If the line is empty, skip to the next
    [[ -z "$habit" ]] && continue

    # Get the last date and hour of this habit: awk split the line by ';', if the column 2 it's the habit print the date and the hour, if has no hour use 00:00, sort and tail -n 1 take the newest
    last=$(awk -F';' -v h="$habit" '$2 == h {print $1, ($3 == "" ? "00:00" : $3)}' "$file_register" | tr -d '\r' | sort | tail -n 1)

    # If the habit has no dates, it was never done
    if [[ -z "$last" ]]; then
        message="o hábito '$habit' ainda nunca foi marcado."
    else
        # Convert both times to seconds (%s), subtract and divide by 60 to have the minutes
        minutes_without=$(( ( now - $(date -d "$last" +%s) ) / 60 ))

        # If the habit was done recently (less minutes than the limit) don't make alert and skip to the next
        (( minutes_without < minutes_limit )) && continue

        message="o hábito '$habit' não é feito há $minutes_without minutos (último: $last)."
    fi

    # Save the alert with the date and hour in a new line of the file (>> add in the end)
    echo "[$(date +"%F %H:%M")] ALERTA: $message" >> "$file_alerts"

done < "$file_habits"