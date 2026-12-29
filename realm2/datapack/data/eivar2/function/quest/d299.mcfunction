tag @s remove r2q299a
tag @s add r2q299d
function eivar2:xp/award_pct {pct:350}
scoreboard players add @s money 102
tellraw @s ["",{"text":"✔ Задание выполнено: ","color":"green"},{"text":"Разведка: Искажённый Двор","color":"green","bold":true},{"text":"  +102 монет","color":"gold"}]
