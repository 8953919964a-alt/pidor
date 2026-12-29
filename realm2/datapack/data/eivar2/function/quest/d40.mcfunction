tag @s remove r2q40a
tag @s add r2q40d
function eivar2:xp/award_pct {pct:1050}
scoreboard players add @s money 174
tellraw @s ["",{"text":"✔ Задание выполнено: ","color":"green"},{"text":"Зачистка: Тлеющий страж","color":"yellow","bold":true},{"text":"  +174 монет","color":"gold"}]
