tag @s remove r2q95a
tag @s add r2q95d
function eivar2:xp/award_pct {pct:1050}
scoreboard players add @s money 154
tellraw @s ["",{"text":"✔ Задание выполнено: ","color":"green"},{"text":"Зачистка: Тенистый тенек","color":"yellow","bold":true},{"text":"  +154 монет","color":"gold"}]
