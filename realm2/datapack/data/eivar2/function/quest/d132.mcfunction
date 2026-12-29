tag @s remove r2q132a
tag @s add r2q132d
function eivar2:xp/award_pct {pct:2600}
scoreboard players add @s money 380
tellraw @s ["",{"text":"✔ Задание выполнено: ","color":"green"},{"text":"Охота: Ледяной Хранитель Вершины","color":"red","bold":true},{"text":"  +380 монет","color":"gold"}]
