tag @s remove r2q262a
tag @s add r2q262d
function eivar2:xp/award_pct {pct:1050}
scoreboard players add @s money 102
tellraw @s ["",{"text":"✔ Задание выполнено: ","color":"green"},{"text":"Зачистка: Багровый прислужник","color":"yellow","bold":true},{"text":"  +102 монет","color":"gold"}]
