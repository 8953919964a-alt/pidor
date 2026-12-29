tag @s remove r2q71a
tag @s add r2q71d
function eivar2:xp/award_pct {pct:2600}
scoreboard players add @s money 340
tellraw @s ["",{"text":"✔ Задание выполнено: ","color":"green"},{"text":"Охота: Сумеречный Шёпот","color":"red","bold":true},{"text":"  +340 монет","color":"gold"}]
