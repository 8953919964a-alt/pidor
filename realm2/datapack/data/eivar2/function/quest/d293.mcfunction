tag @s remove r2q293a
tag @s add r2q293d
function eivar2:xp/award_pct {pct:350}
scoreboard players add @s money 100
clear @s minecraft:ancient_debris 28
tellraw @s ["",{"text":"✔ Задание выполнено: ","color":"green"},{"text":"Сбор: ancient debris","color":"aqua","bold":true},{"text":"  +100 монет","color":"gold"}]
