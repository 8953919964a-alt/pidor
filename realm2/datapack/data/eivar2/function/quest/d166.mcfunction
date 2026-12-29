tag @s remove r2q166a
tag @s add r2q166d
function eivar2:xp/award_pct {pct:1050}
scoreboard players add @s money 198
tellraw @s ["",{"text":"✔ Задание выполнено: ","color":"green"},{"text":"Зачистка: Кристальный пик","color":"yellow","bold":true},{"text":"  +198 монет","color":"gold"}]
