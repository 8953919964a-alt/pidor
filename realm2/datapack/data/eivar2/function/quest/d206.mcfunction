tag @s remove r2q206a
tag @s add r2q206d
function eivar2:xp/award_pct {pct:1050}
scoreboard players add @s money 118
tellraw @s ["",{"text":"✔ Задание выполнено: ","color":"green"},{"text":"Зачистка: Коралловый скелет","color":"yellow","bold":true},{"text":"  +118 монет","color":"gold"}]
