tag @s remove r2q287a
tag @s add r2q287d
function eivar2:xp/award_pct {pct:1050}
scoreboard players add @s money 202
tellraw @s ["",{"text":"✔ Задание выполнено: ","color":"green"},{"text":"Зачистка: Багровый страж бездны","color":"yellow","bold":true},{"text":"  +202 монет","color":"gold"}]
