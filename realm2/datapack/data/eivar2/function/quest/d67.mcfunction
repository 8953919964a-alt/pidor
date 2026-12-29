tag @s remove r2q67a
tag @s add r2q67d
function eivar2:xp/award_pct {pct:2600}
scoreboard players add @s money 340
tellraw @s ["",{"text":"✔ Задание выполнено: ","color":"green"},{"text":"Охота: Сумеречный Прядильщик","color":"red","bold":true},{"text":"  +340 монет","color":"gold"}]
