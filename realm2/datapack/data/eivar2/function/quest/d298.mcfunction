tag @s remove r2q298a
tag @s add r2q298d
function eivar2:xp/award_pct {pct:350}
scoreboard players add @s money 94
tellraw @s ["",{"text":"✔ Задание выполнено: ","color":"green"},{"text":"Разведка: Звёздный Провал","color":"green","bold":true},{"text":"  +94 монет","color":"gold"}]
