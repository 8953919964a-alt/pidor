tag @s remove r2q172a
tag @s add r2q172d
function eivar2:xp/award_pct {pct:350}
scoreboard players add @s money 90
clear @s minecraft:quartz 24
tellraw @s ["",{"text":"✔ Задание выполнено: ","color":"green"},{"text":"Сбор: quartz","color":"aqua","bold":true},{"text":"  +90 монет","color":"gold"}]
