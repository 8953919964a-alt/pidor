tag @s remove r2q118a
tag @s add r2q118d
function eivar2:xp/award_pct {pct:350}
scoreboard players add @s money 94
tellraw @s ["",{"text":"✔ Задание выполнено: ","color":"green"},{"text":"Разведка: Дубовый Трон","color":"green","bold":true},{"text":"  +94 монет","color":"gold"}]
