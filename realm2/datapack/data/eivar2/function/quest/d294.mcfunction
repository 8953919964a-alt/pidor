tag @s remove r2q294a
tag @s add r2q294d
function eivar2:xp/award_pct {pct:350}
scoreboard players add @s money 110
clear @s minecraft:netherite_scrap 32
tellraw @s ["",{"text":"✔ Задание выполнено: ","color":"green"},{"text":"Сбор: netherite scrap","color":"aqua","bold":true},{"text":"  +110 монет","color":"gold"}]
