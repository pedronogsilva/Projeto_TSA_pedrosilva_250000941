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

## Funcionalidades
- Adicionar hábitos;
- Marcar um hábito como feito hoje;
- Ver o streak atual e o melhor streak de cada hábito;
- Ver o resumo dos últimos 7 dias de cada hábito;
- Remover um hábito.

## Como utilizar

Ao executar o script aparece o menu principal. Para escolher uma opção, escreve o número e prime ENTER. Depois de cada ação, prime ENTER para voltar ao menu.

### 1) Adicionar hábito
Escreve o nome do hábito (por exemplo `ler`). O nome é guardado com a primeira letra em maiúscula (`Ler`). Não são aceites nomes vazios nem hábitos repetidos.

### 2) Marcar hábito como feito hoje
É mostrada a lista de hábitos numerada. Escreve o número do hábito que cumpriste hoje. Cada hábito só pode ser marcado uma vez por dia.

### 3) Ver streaks
Mostra, para cada hábito, o streak atual (dias seguidos até hoje) e o melhor streak de sempre. Se ainda não marcaste o hábito hoje, o streak não se perde: a contagem parte de ontem.

### 4) Resumo da semana
Mostra os últimos 7 dias de cada hábito: ✔ se foi feito, ✘ se não foi. A última coluna é sempre o dia de hoje.

### 5) Remover hábito
Escolhe o número do hábito a remover e confirma com `s`. O hábito e todos os seus registos são apagados. Qualquer outra resposta cancela a remoção.

### 0) Sair
Termina o programa.