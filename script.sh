#!/usr/bin/bash

break_ () {
    echo
    read -r -p "Prima ENTER para voltar ao menu..."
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

while true; do
    main_menu
    read -r -p "Escolha uma opção:" option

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