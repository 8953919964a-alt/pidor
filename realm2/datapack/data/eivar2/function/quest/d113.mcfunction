tag @s remove r2q113a
tag @s add r2q113d
function eivar2:xp/award_pct {pct:350}
scoreboard players add @s money 100
clear @s minecraft:glow_berries 28
tellraw @s ["",{"text":"✔ Задание выполнено: ","color":"green"},{"text":"Сбор: glow berries","color":"aqua","bold":true},{"text":"  +100 монет","color":"gold"}]
