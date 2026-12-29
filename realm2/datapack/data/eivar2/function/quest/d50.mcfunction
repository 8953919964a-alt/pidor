tag @s remove r2q50a
tag @s add r2q50d
function eivar2:xp/award_pct {pct:350}
scoreboard players add @s money 70
clear @s minecraft:coal 16
tellraw @s ["",{"text":"✔ Задание выполнено: ","color":"green"},{"text":"Сбор: coal","color":"aqua","bold":true},{"text":"  +70 монет","color":"gold"}]
