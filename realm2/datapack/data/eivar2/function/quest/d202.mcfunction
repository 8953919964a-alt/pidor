tag @s remove r2q202a
tag @s add r2q202d
function eivar2:xp/award_pct {pct:1050}
scoreboard players add @s money 102
tellraw @s ["",{"text":"✔ Задание выполнено: ","color":"green"},{"text":"Зачистка: Коралловый прилив","color":"yellow","bold":true},{"text":"  +102 монет","color":"gold"}]
