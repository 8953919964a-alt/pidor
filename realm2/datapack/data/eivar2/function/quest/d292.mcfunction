tag @s remove r2q292a
tag @s add r2q292d
function eivar2:xp/award_pct {pct:350}
scoreboard players add @s money 90
clear @s minecraft:echo_shard 24
tellraw @s ["",{"text":"✔ Задание выполнено: ","color":"green"},{"text":"Сбор: echo shard","color":"aqua","bold":true},{"text":"  +90 монет","color":"gold"}]
