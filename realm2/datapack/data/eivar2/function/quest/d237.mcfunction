tag @s remove r2q237a
tag @s add r2q237d
function eivar2:xp/award_pct {pct:350}
scoreboard players add @s money 86
tellraw @s ["",{"text":"✔ Задание выполнено: ","color":"green"},{"text":"Разведка: Соляная Яма","color":"green","bold":true},{"text":"  +86 монет","color":"gold"}]
