tag @s remove r2q59a
tag @s add r2q59d
function eivar2:xp/award_pct {pct:350}
scoreboard players add @s money 102
tellraw @s ["",{"text":"✔ Задание выполнено: ","color":"green"},{"text":"Разведка: Пустой Алтарь","color":"green","bold":true},{"text":"  +102 монет","color":"gold"}]
