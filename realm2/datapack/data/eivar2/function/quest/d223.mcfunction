tag @s remove r2q223a
tag @s add r2q223d
function eivar2:xp/award_pct {pct:1350}
scoreboard players add @s money 186
tellraw @s ["",{"text":"✔ Задание выполнено: ","color":"green"},{"text":"Зачистка: Коралловый левиафан","color":"yellow","bold":true},{"text":"  +186 монет","color":"gold"}]
