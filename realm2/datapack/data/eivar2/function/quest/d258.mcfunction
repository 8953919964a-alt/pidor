tag @s remove r2q258a
tag @s add r2q258d
function eivar2:xp/award_pct {pct:2600}
scoreboard players add @s money 460
tellraw @s ["",{"text":"✔ Задание выполнено: ","color":"green"},{"text":"Охота: Пустотный Последний Владыка","color":"red","bold":true},{"text":"  +460 монет","color":"gold"}]
