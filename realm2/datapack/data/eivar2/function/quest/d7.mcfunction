tag @s remove r2q7a
tag @s add r2q7d
function eivar2:xp/award_pct {pct:2600}
scoreboard players add @s money 300
tellraw @s ["",{"text":"✔ Задание выполнено: ","color":"green"},{"text":"Охота: Пепельный Хранитель Пепла","color":"red","bold":true},{"text":"  +300 монет","color":"gold"}]
