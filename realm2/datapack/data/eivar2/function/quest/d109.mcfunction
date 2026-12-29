tag @s remove r2q109a
tag @s add r2q109d
function eivar2:xp/award_pct {pct:350}
scoreboard players add @s money 60
clear @s minecraft:oak_log 12
tellraw @s ["",{"text":"✔ Задание выполнено: ","color":"green"},{"text":"Сбор: oak log","color":"aqua","bold":true},{"text":"  +60 монет","color":"gold"}]
