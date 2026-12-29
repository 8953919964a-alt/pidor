tag @s remove r2q270a
tag @s add r2q270d
function eivar2:xp/award_pct {pct:1050}
scoreboard players add @s money 134
tellraw @s ["",{"text":"✔ Задание выполнено: ","color":"green"},{"text":"Зачистка: Багровый уста","color":"yellow","bold":true},{"text":"  +134 монет","color":"gold"}]
