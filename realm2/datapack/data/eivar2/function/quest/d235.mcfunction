tag @s remove r2q235a
tag @s add r2q235d
function eivar2:xp/award_pct {pct:350}
scoreboard players add @s money 70
tellraw @s ["",{"text":"✔ Задание выполнено: ","color":"green"},{"text":"Разведка: Затонувший Двор","color":"green","bold":true},{"text":"  +70 монет","color":"gold"}]
