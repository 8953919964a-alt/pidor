tag @s remove r2q114a
tag @s add r2q114d
function eivar2:xp/award_pct {pct:350}
scoreboard players add @s money 110
clear @s minecraft:honeycomb 32
tellraw @s ["",{"text":"✔ Задание выполнено: ","color":"green"},{"text":"Сбор: honeycomb","color":"aqua","bold":true},{"text":"  +110 монет","color":"gold"}]
