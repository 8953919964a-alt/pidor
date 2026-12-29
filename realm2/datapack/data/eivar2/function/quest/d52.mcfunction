tag @s remove r2q52a
tag @s add r2q52d
function eivar2:xp/award_pct {pct:350}
scoreboard players add @s money 90
clear @s minecraft:string 24
tellraw @s ["",{"text":"✔ Задание выполнено: ","color":"green"},{"text":"Сбор: string","color":"aqua","bold":true},{"text":"  +90 монет","color":"gold"}]
