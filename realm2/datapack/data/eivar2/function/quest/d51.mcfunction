tag @s remove r2q51a
tag @s add r2q51d
function eivar2:xp/award_pct {pct:350}
scoreboard players add @s money 80
clear @s minecraft:rotten_flesh 20
tellraw @s ["",{"text":"✔ Задание выполнено: ","color":"green"},{"text":"Сбор: rotten flesh","color":"aqua","bold":true},{"text":"  +80 монет","color":"gold"}]
