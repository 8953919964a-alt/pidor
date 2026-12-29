tag @s remove r2q242a
tag @s add r2q242d
function eivar2:xp/award_pct {pct:2600}
scoreboard players add @s money 460
tellraw @s ["",{"text":"✔ Задание выполнено: ","color":"green"},{"text":"Охота: Аркх, Голос Бездны","color":"red","bold":true},{"text":"  +460 монет","color":"gold"}]
