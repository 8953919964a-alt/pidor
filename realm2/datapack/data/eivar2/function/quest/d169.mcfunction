tag @s remove r2q169a
tag @s add r2q169d
function eivar2:xp/award_pct {pct:350}
scoreboard players add @s money 60
clear @s minecraft:gold_ingot 12
tellraw @s ["",{"text":"✔ Задание выполнено: ","color":"green"},{"text":"Сбор: gold ingot","color":"aqua","bold":true},{"text":"  +60 монет","color":"gold"}]
