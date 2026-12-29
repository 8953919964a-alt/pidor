tag @s remove r2q53a
tag @s add r2q53d
function eivar2:xp/award_pct {pct:350}
scoreboard players add @s money 100
clear @s minecraft:leather 28
tellraw @s ["",{"text":"✔ Задание выполнено: ","color":"green"},{"text":"Сбор: leather","color":"aqua","bold":true},{"text":"  +100 монет","color":"gold"}]
