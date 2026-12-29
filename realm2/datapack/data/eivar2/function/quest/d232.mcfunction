tag @s remove r2q232a
tag @s add r2q232d
function eivar2:xp/award_pct {pct:350}
scoreboard players add @s money 90
clear @s minecraft:emerald 24
tellraw @s ["",{"text":"✔ Задание выполнено: ","color":"green"},{"text":"Сбор: emerald","color":"aqua","bold":true},{"text":"  +90 монет","color":"gold"}]
