tag @s remove r2q230a
tag @s add r2q230d
function eivar2:xp/award_pct {pct:350}
scoreboard players add @s money 70
clear @s minecraft:nautilus_shell 16
tellraw @s ["",{"text":"✔ Задание выполнено: ","color":"green"},{"text":"Сбор: nautilus shell","color":"aqua","bold":true},{"text":"  +70 монет","color":"gold"}]
