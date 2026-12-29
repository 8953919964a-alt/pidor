tag @s remove r2q291a
tag @s add r2q291d
function eivar2:xp/award_pct {pct:350}
scoreboard players add @s money 80
clear @s minecraft:ghast_tear 20
tellraw @s ["",{"text":"✔ Задание выполнено: ","color":"green"},{"text":"Сбор: ghast tear","color":"aqua","bold":true},{"text":"  +80 монет","color":"gold"}]
