tag @s remove r2q55a
tag @s add r2q55d
function eivar2:xp/award_pct {pct:350}
scoreboard players add @s money 70
tellraw @s ["",{"text":"✔ Задание выполнено: ","color":"green"},{"text":"Разведка: Пепельный Колодец","color":"green","bold":true},{"text":"  +70 монет","color":"gold"}]
