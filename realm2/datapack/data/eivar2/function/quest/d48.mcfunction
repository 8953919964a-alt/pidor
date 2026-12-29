tag @s remove r2q48a
tag @s add r2q48d
function eivar2:xp/award_pct {pct:1350}
scoreboard players add @s money 206
tellraw @s ["",{"text":"✔ Задание выполнено: ","color":"green"},{"text":"Зачистка: Выжженный трупоед","color":"yellow","bold":true},{"text":"  +206 монет","color":"gold"}]
