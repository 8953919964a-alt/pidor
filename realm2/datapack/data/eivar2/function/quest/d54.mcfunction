tag @s remove r2q54a
tag @s add r2q54d
function eivar2:xp/award_pct {pct:350}
scoreboard players add @s money 110
clear @s minecraft:wheat 32
tellraw @s ["",{"text":"✔ Задание выполнено: ","color":"green"},{"text":"Сбор: wheat","color":"aqua","bold":true},{"text":"  +110 монет","color":"gold"}]
