tag @s remove r2q46a
tag @s add r2q46d
function eivar2:xp/award_pct {pct:1050}
scoreboard players add @s money 198
tellraw @s ["",{"text":"✔ Задание выполнено: ","color":"green"},{"text":"Зачистка: Пепельный скелет","color":"yellow","bold":true},{"text":"  +198 монет","color":"gold"}]
