tag @s remove r2q201a
tag @s add r2q201d
function eivar2:xp/award_pct {pct:1050}
scoreboard players add @s money 98
tellraw @s ["",{"text":"✔ Задание выполнено: ","color":"green"},{"text":"Зачистка: Коралловый жрец","color":"yellow","bold":true},{"text":"  +98 монет","color":"gold"}]
