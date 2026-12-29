tag @s remove r2q22a
tag @s add r2q22d
function eivar2:xp/award_pct {pct:1050}
scoreboard players add @s money 102
tellraw @s ["",{"text":"✔ Задание выполнено: ","color":"green"},{"text":"Зачистка: Выжженный скелет","color":"yellow","bold":true},{"text":"  +102 монет","color":"gold"}]
