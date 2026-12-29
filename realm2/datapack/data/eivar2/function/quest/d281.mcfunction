tag @s remove r2q281a
tag @s add r2q281d
function eivar2:xp/award_pct {pct:1050}
scoreboard players add @s money 178
tellraw @s ["",{"text":"✔ Задание выполнено: ","color":"green"},{"text":"Зачистка: Бездонный страж бездны","color":"yellow","bold":true},{"text":"  +178 монет","color":"gold"}]
