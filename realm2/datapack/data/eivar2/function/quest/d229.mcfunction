tag @s remove r2q229a
tag @s add r2q229d
function eivar2:xp/award_pct {pct:350}
scoreboard players add @s money 60
clear @s minecraft:prismarine_shard 12
tellraw @s ["",{"text":"✔ Задание выполнено: ","color":"green"},{"text":"Сбор: prismarine shard","color":"aqua","bold":true},{"text":"  +60 монет","color":"gold"}]
