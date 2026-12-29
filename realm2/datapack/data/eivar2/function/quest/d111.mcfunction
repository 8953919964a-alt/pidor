tag @s remove r2q111a
tag @s add r2q111d
function eivar2:xp/award_pct {pct:350}
scoreboard players add @s money 80
clear @s minecraft:gunpowder 20
tellraw @s ["",{"text":"✔ Задание выполнено: ","color":"green"},{"text":"Сбор: gunpowder","color":"aqua","bold":true},{"text":"  +80 монет","color":"gold"}]
