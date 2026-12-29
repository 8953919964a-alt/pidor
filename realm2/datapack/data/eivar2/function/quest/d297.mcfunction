tag @s remove r2q297a
tag @s add r2q297d
function eivar2:xp/award_pct {pct:350}
scoreboard players add @s money 86
tellraw @s ["",{"text":"✔ Задание выполнено: ","color":"green"},{"text":"Разведка: Немая Часовня","color":"green","bold":true},{"text":"  +86 монет","color":"gold"}]
