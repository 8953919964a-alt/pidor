tag @s remove r2q231a
tag @s add r2q231d
function eivar2:xp/award_pct {pct:350}
scoreboard players add @s money 80
clear @s minecraft:ink_sac 20
tellraw @s ["",{"text":"✔ Задание выполнено: ","color":"green"},{"text":"Сбор: ink sac","color":"aqua","bold":true},{"text":"  +80 монет","color":"gold"}]
