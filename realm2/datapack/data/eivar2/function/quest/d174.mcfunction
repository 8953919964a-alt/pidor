tag @s remove r2q174a
tag @s add r2q174d
function eivar2:xp/award_pct {pct:350}
scoreboard players add @s money 110
clear @s minecraft:lapis_lazuli 32
tellraw @s ["",{"text":"✔ Задание выполнено: ","color":"green"},{"text":"Сбор: lapis lazuli","color":"aqua","bold":true},{"text":"  +110 монет","color":"gold"}]
