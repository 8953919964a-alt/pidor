tag @s remove r2q278a
tag @s add r2q278d
function eivar2:xp/award_pct {pct:1350}
scoreboard players add @s money 166
tellraw @s ["",{"text":"✔ Задание выполнено: ","color":"green"},{"text":"Зачистка: Багровый тиран","color":"yellow","bold":true},{"text":"  +166 монет","color":"gold"}]
