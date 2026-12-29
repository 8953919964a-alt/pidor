tag @s remove r2q90a
tag @s add r2q90d
function eivar2:xp/award_pct {pct:1050}
scoreboard players add @s money 134
tellraw @s ["",{"text":"✔ Задание выполнено: ","color":"green"},{"text":"Зачистка: Тенистый ворон","color":"yellow","bold":true},{"text":"  +134 монет","color":"gold"}]
