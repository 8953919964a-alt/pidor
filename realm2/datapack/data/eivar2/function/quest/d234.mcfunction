tag @s remove r2q234a
tag @s add r2q234d
function eivar2:xp/award_pct {pct:350}
scoreboard players add @s money 110
clear @s minecraft:kelp 32
tellraw @s ["",{"text":"✔ Задание выполнено: ","color":"green"},{"text":"Сбор: kelp","color":"aqua","bold":true},{"text":"  +110 монет","color":"gold"}]
