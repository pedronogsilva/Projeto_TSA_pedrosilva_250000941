#!/usr/bin/bash

# Create a variable of the file the will be save tha data
file_habits="habits.txt"; file_register="register.csv"

start_files() { touch "$file_habits" "$file_register" 
}

break_ () { echo; read -r -p "Prima ENTER para voltar ao menu..."
}


add_habits () {
    echo "Coming soon"
}


mark_done () {
    echo "Coming soon"
}


see_streaks () {
    echo "Coming soon"
}


summary_week () {
    echo "Coming soon"
}


remove_habit () {
    echo "Coming soon"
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
        0) echo "Exiting..." && exit 0 ;;
        *) echo "Invalid Option! Try a number between 0 and 5."; break_ ;;
    esac
done