tag @s remove r2q288a
tag @s add r2q288d
function eivar2:xp/award_pct {pct:1350}
scoreboard players add @s money 206
tellraw @s ["",{"text":"✔ Задание выполнено: ","color":"green"},{"text":"Зачистка: Багровый разлом","color":"yellow","bold":true},{"text":"  +206 монет","color":"gold"}]
