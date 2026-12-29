tag @s remove r2q49a
tag @s add r2q49d
function eivar2:xp/award_pct {pct:350}
scoreboard players add @s money 60
clear @s minecraft:bone 12
tellraw @s ["",{"text":"✔ Задание выполнено: ","color":"green"},{"text":"Сбор: bone","color":"aqua","bold":true},{"text":"  +60 монет","color":"gold"}]
