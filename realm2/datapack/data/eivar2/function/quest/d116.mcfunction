tag @s remove r2q116a
tag @s add r2q116d
function eivar2:xp/award_pct {pct:350}
scoreboard players add @s money 78
tellraw @s ["",{"text":"✔ Задание выполнено: ","color":"green"},{"text":"Разведка: Мшистый Круг","color":"green","bold":true},{"text":"  +78 монет","color":"gold"}]
