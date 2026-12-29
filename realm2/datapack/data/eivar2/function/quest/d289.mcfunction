tag @s remove r2q289a
tag @s add r2q289d
function eivar2:xp/award_pct {pct:350}
scoreboard players add @s money 60
clear @s minecraft:blaze_rod 12
tellraw @s ["",{"text":"✔ Задание выполнено: ","color":"green"},{"text":"Сбор: blaze rod","color":"aqua","bold":true},{"text":"  +60 монет","color":"gold"}]
