# Projeto_TSA_pedrosilva_250000941
Projeto da cadeira de Tecnologia de Scripting e Automação do curso de Redes e Sistemas Informáticos 

## Autor
Pedro Silva - 250000941

## Ideia do Projeto
Gestor de Hábitos

O Gestor de Hábitos é uma aplicação de terminal que permite ao utilizador criar hábitos (por exemplo, treino, leitura ou beber água), marcá-los como cumpridos em cada dia e consultar quantos dias seguidos os tem mantido.
O objetivo é incentivar a consistência, mostrando de forma simples o progresso diário e semanal.

### Ideia extra 
Mantendo o princípio de o hábito ser **diário**, definir um **cron job** para se executar um script (de dois em dois dias por exemplo) que **avalie a execução** dos hábitos listados e verifica quais os hábitos que não foram executados nos últimos n dias e gerar algum tipo de **alerta** para o utilizador    

## Ficheiros

O Gestor de Hábitos possui três ficheiros, o script sendo o principal que será executado, o fichieiro 'habits.txt' sendo este onde será guarda os hábitos existentes. Em seguida o 'register.csv' será onde os streaks serão guardados e depois extraidos para visualização pelo utilizador.
