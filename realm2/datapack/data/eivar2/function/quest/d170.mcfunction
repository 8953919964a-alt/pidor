tag @s remove r2q170a
tag @s add r2q170d
function eivar2:xp/award_pct {pct:350}
scoreboard players add @s money 70
clear @s minecraft:diamond 16
tellraw @s ["",{"text":"✔ Задание выполнено: ","color":"green"},{"text":"Сбор: diamond","color":"aqua","bold":true},{"text":"  +70 монет","color":"gold"}]
