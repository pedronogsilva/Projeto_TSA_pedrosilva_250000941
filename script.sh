#!/usr/bin/bash

# Create a variable of the file the will be save tha data
file_habits="habits.txt"; file_register="register.csv"; file_alerts="alerts.txt"

start_files() { touch "$file_habits" "$file_register" "$file_alerts"
}

break_ () { echo; read -r -p "Prima ENTER para voltar ao menu..."
}


add_habits () {
    # Menu for add more habits
    echo; echo "---------------------------------"
    read -r -p "Nome do hábito: " habit_name

    # Verify if the habit name is valid, so check if not empty and don't save in the variable
    if [[ -z "${habit_name// /}" ]]; then
        echo "Nome do hábito inválido!"; return
    fi

    # Capitalize
    habit_name="${habit_name,,}"; habit_name="${habit_name^}"

    # Verify if 'habit_name' already exists, but don't print in terminal; the line it's THE SAME; ignore capitalize; The text it's literal
    if grep -qxiF "$habit_name" "$file_habits"; then
        echo "O hábito que pretende criar já existe."; return
    fi

    # Save the habit in file in a new line
    echo "$habit_name" >> "$file_habits"; echo "Info: Hábito '$habit_name' adicionado com sucesso!"
}


mark_done () {
    # Menu for mark done habits
    echo; echo "---------------------------------"

    # Verify if the file has habits, the ! it's a NOT, and -s verify if the file exists and is not empty
    if [[ ! -s "$file_habits" ]]; then
        echo "Ainda não existem hábitos. Adicione um primeiro."; return
    fi

    # Show the habits with a number in front of each one
    echo "Hábitos disponíveis:"
    nl -w2 -s") " "$file_habits"
    echo

    read -r -p "Número do hábito: " choice

    # Count how many habits exist
    local total
    total=$(wc -l < "$file_habits")

    # Verify if the choice is a number and is inside the valid range
    if [[ ! "$choice" =~ ^[0-9]+$ ]] || (( 10#$choice < 1 || 10#$choice > total )); then
        echo "Opção inválida! Escolha um número entre 1 e $total."; return
    fi

    # Get the habit name from the chosen line and today's date
    local habit_name today
    habit_name=$(sed -n "$((10#$choice))p" "$file_habits")
    today=$(date +%F)

    # Verify if the habit is already marked today, awk compare the column 1 (date) and the column 2 (habit)
    if awk -F';' -v d="$today" -v h="$habit_name" '$1 == d && $2 == h {found=1} END {exit !found}' "$file_register"; then
        echo "O hábito '$habit_name' já foi marcado hoje."; return
    fi

    # Save the register in a new line (date;habit;hour)
    echo "$today;$habit_name;$(date +%H:%M)" >> "$file_register"
    echo "Info: Hábito '$habit_name' marcado como feito hoje!"
}


see_streaks () {
    echo; echo "---------------------------------"

    # Verify if the file has habits, the ! it's a NOT, and -s verify if the file exists and is not empty
    if [[ ! -s "$file_habits" ]]; then
        echo "Ainda não existem hábitos. Adicione um primeiro."; return
    fi

    # Verify if the file has registers, the ! it's a NOT, and -s verify if the file exists and is not empty
    if [[ ! -s "$file_register" ]]; then
        echo "Ainda não existem registos. Marque um hábito primeiro."; return
    fi

    # Variables only exists inside this function (local), and save the date of today and yesterday
    local habit dates current best run prev day check today yesterday
    today=$(date +%F)
    yesterday=$(date -d "yesterday" +%F)

    # Print the title of the table, %-20s it's a column with 20 spaces align to the left
    printf "%-20s %-12s %s\n" "Hábito" "Streak" "Melhor"
    echo "---------------------------------"

    # Read the file of habits, one habit per line, and save in the variable 'habit'
    while IFS= read -r habit; do
        # Remove the \r in the end of the name, it's only for files made in Windows
        habit="${habit%$'\r'}"

        # Get all the dates of this habit: awk split the line by ';', if the column 2 it's the same of the habit print the column 1 (the date), then sort and remove the repeated
        dates=$(awk -F';' -v h="$habit" '$2 == h {print $1}' "$file_register" | sort -u)

        # If today is not marked yet, the streak is still alive, so start from yesterday
        current=0
        if grep -qxF "$today" <<< "$dates"; then
            check="$today"
        else
            check="$yesterday"
        fi

        # Go back day by day while the date exists in the register, and add 1 in each day
        while grep -qxF "$check" <<< "$dates"; do
            current=$((current + 1))
            check=$(date -d "$check -1 day" +%F)
        done

        # ---- Best streak ----
        # 'run' it's the streak in progress, 'best' it's the biggest streak found, 'prev' it's the date before
        best=0; run=0; prev=""
        while IFS= read -r day; do
            # If the line is empty (habit without registers), skip to the next
            [[ -z "$day" ]] && continue

            # If this date is the day after the previous one, the streak continues, if not start again in 1
            if [[ -n "$prev" && "$(date -d "$prev +1 day" +%F)" == "$day" ]]; then
                run=$((run + 1))
            else
                run=1
            fi

            # If the streak in progress it's bigger than the best, update the best
            (( run > best )) && best=$run
            # Save this date to compare with the next one
            prev="$day"
        done <<< "$dates"

        # Print the line of the table with the habit, the current streak and the best streak
        printf "%-20s %-12s %s\n" "$habit" "$current dias" "$best dias"

    done < "$file_habits"
}


summary_week () {
    echo; echo "---------------------------------"

    # Verify if the file has habits, the ! it's a NOT, and -s verify if the file exists and is not empty
    if [[ ! -s "$file_habits" ]]; then
        echo "Ainda não existem hábitos. Adicione um primeiro."; return
    fi

    # Verify if the file has registers, the ! it's a NOT, and -s verify if the file exists and is not empty
    if [[ ! -s "$file_register" ]]; then
        echo "Ainda não existem registos. Marque um hábito primeiro."; return
    fi

    # Variables only exists inside this function (local)
    local habit dates i day total

    # Print the title of the table, each day of the last 7 days (6 days ago until today)
    printf "%-15s" "Hábito"
    for i in 6 5 4 3 2 1 0; do
        printf "%-4s" "$(date -d "$i days ago" +%d)"
    done
    echo "Total"
    echo "---------------------------------"

    # Read the file of habits, one habit per line, and save in the variable 'habit'
    while IFS= read -r habit; do
        # Remove the \r in the end of the name, it's only for files made in Windows
        habit="${habit%$'\r'}"

        # Get all the dates of this habit, sorted and without the repeated
        dates=$(awk -F';' -v h="$habit" '$2 == h {print $1}' "$file_register" | sort -u)

        # Print the name of the habit and start the counter of the week
        total=0
        printf "%-15s" "$habit"

        # Go through the last 7 days, from the oldest until today
        for i in 6 5 4 3 2 1 0; do
            day=$(date -d "$i days ago" +%F)

            # If the day exists in the dates of the habit print ✔ and add 1, if not print ✘
            if grep -qxF "$day" <<< "$dates"; then
                printf "✔   "
                total=$((total + 1))
            else
                printf "✘   "
            fi
        done

        # Print the total of days done in the week
        echo "$total/7"

    done < "$file_habits"
}


remove_habit () {
    echo; echo "---------------------------------"

    # Verify if the file has habits, the ! it's a NOT, and -s verify if the file exists and is not empty
    if [[ ! -s "$file_habits" ]]; then
        echo "Ainda não existem hábitos para remover."; return
    fi

    # Variables only exists inside this function (local)
    local choice total habit_name confirm

    # Show the habits with a number in front of each one
    echo "Hábitos disponíveis:"
    nl -w2 -s") " "$file_habits"
    echo

    read -r -p "Número do hábito a remover: " choice

    # Count how many habits exist
    total=$(wc -l < "$file_habits")

    # Verify if the choice is a number and is inside the valid range
    if [[ ! "$choice" =~ ^[0-9]+$ ]] || (( 10#$choice < 1 || 10#$choice > total )); then
        echo "Opção inválida! Escolha um número entre 1 e $total."; return
    fi

    # Get the habit name from the chosen line
    habit_name=$(sed -n "$((10#$choice))p" "$file_habits")

    # Ask for confirmation, ${confirm,,} put the answer in lowercase so 'S' and 's' both work
    read -r -p "Tem a certeza que quer remover '$habit_name' e os seus registos? (s/n): " confirm
    if [[ "${confirm,,}" != "s" ]]; then
        echo "Remoção cancelada."; return
    fi

    # Delete the line of the habit from the file of habits
    sed -i "$((10#$choice))d" "$file_habits"

    # Keep in the register only the lines where the column 2 is NOT the habit, save in a temporary file and then replace the original
    awk -F';' -v h="$habit_name" '$2 != h' "$file_register" > "$file_register.tmp" && mv "$file_register.tmp" "$file_register"

    echo "Info: Hábito '$habit_name' removido com sucesso!"
}

see_alerts () {
    echo; echo "---------------------------------"

    # Verify if the file has alerts, the ! it's a NOT, and -s verify if the file exists and is not empty
    if [[ ! -s "$file_alerts" ]]; then
        echo "Não existem alertas."; return
    fi

    echo "Hábitos com alerta:"

    # grep -o show only the text between the ' ' (the name of the habit), tr -d remove the ', sort -u order and remove the repeated
    grep -o "'[^']*'" "$file_alerts" | tr -d "'" | sort -u
}

# Main menu of the application
main_menu () {
    clear
    echo "Gestor de Hábitos | $(date +"%d/%m/%Y  %H:%M")"
    echo "---------------------------------"
    echo " 1) Adicionar hábito"
    echo " 2) Marcar hábito como feito hoje"
    echo " 3) Ver streaks"
    echo " 4) Resumo da semana"
    echo " 5) Remover hábito"
    echo " 6) Ver alertas"
    echo " 0) Sair"
}


# Call the function then will be create te files
start_files

# Cicle of the main menu tha application, this goes be the principal function
while true; do
    main_menu
    # Read the option selected by the user
    read -r -p "Escolha uma opção:" option

    # Read the option by the user and call the right function to executed or exiting the application
    case "$option" in
        1) add_habits;   break_ ;;
        2) mark_done;    break_ ;;
        3) see_streaks;  break_ ;;
        4) summary_week; break_ ;;
        5) remove_habit; break_ ;;
        6) see_alerts; break_ ;;
        0) echo "Exiting..." && exit 0 ;;
        *) echo "Invalid Option! Try a number between 0 and 5."; break_ ;;
    esac
done