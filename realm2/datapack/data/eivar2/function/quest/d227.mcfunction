tag @s remove r2q227a
tag @s add r2q227d
function eivar2:xp/award_pct {pct:1050}
scoreboard players add @s money 202
tellraw @s ["",{"text":"✔ Задание выполнено: ","color":"green"},{"text":"Зачистка: Коралловый моллюск","color":"yellow","bold":true},{"text":"  +202 монет","color":"gold"}]
