tag @s remove r2q110a
tag @s add r2q110d
function eivar2:xp/award_pct {pct:350}
scoreboard players add @s money 70
clear @s minecraft:spider_eye 16
tellraw @s ["",{"text":"✔ Задание выполнено: ","color":"green"},{"text":"Сбор: spider eye","color":"aqua","bold":true},{"text":"  +70 монет","color":"gold"}]
