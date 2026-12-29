tag @s remove r2q210a
tag @s add r2q210d
function eivar2:xp/award_pct {pct:1050}
scoreboard players add @s money 134
tellraw @s ["",{"text":"✔ Задание выполнено: ","color":"green"},{"text":"Зачистка: Коралловый сирена","color":"yellow","bold":true},{"text":"  +134 монет","color":"gold"}]
