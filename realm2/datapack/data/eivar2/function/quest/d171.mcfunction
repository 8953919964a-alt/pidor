tag @s remove r2q171a
tag @s add r2q171d
function eivar2:xp/award_pct {pct:350}
scoreboard players add @s money 80
clear @s minecraft:amethyst_shard 20
tellraw @s ["",{"text":"✔ Задание выполнено: ","color":"green"},{"text":"Сбор: amethyst shard","color":"aqua","bold":true},{"text":"  +80 монет","color":"gold"}]
