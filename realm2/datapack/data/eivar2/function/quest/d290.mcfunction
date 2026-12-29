tag @s remove r2q290a
tag @s add r2q290d
function eivar2:xp/award_pct {pct:350}
scoreboard players add @s money 70
clear @s minecraft:ender_pearl 16
tellraw @s ["",{"text":"✔ Задание выполнено: ","color":"green"},{"text":"Сбор: ender pearl","color":"aqua","bold":true},{"text":"  +70 монет","color":"gold"}]
