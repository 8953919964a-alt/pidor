tag @s remove r2q179a
tag @s add r2q179d
function eivar2:xp/award_pct {pct:350}
scoreboard players add @s money 102
tellraw @s ["",{"text":"✔ Задание выполнено: ","color":"green"},{"text":"Разведка: Сияющий Алтарь","color":"green","bold":true},{"text":"  +102 монет","color":"gold"}]
