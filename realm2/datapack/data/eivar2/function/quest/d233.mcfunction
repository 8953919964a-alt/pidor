tag @s remove r2q233a
tag @s add r2q233d
function eivar2:xp/award_pct {pct:350}
scoreboard players add @s money 100
clear @s minecraft:copper_ingot 28
tellraw @s ["",{"text":"✔ Задание выполнено: ","color":"green"},{"text":"Сбор: copper ingot","color":"aqua","bold":true},{"text":"  +100 монет","color":"gold"}]
