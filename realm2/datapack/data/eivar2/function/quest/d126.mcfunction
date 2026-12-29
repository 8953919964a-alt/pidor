tag @s remove r2q126a
tag @s add r2q126d
function eivar2:xp/award_pct {pct:2600}
scoreboard players add @s money 380
tellraw @s ["",{"text":"✔ Задание выполнено: ","color":"green"},{"text":"Охота: Кристальный Хранитель Вершины","color":"red","bold":true},{"text":"  +380 монет","color":"gold"}]
