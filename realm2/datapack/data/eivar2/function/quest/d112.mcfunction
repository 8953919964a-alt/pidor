tag @s remove r2q112a
tag @s add r2q112d
function eivar2:xp/award_pct {pct:350}
scoreboard players add @s money 90
clear @s minecraft:iron_ingot 24
tellraw @s ["",{"text":"✔ Задание выполнено: ","color":"green"},{"text":"Сбор: iron ingot","color":"aqua","bold":true},{"text":"  +90 монет","color":"gold"}]
