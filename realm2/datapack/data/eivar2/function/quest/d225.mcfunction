tag @s remove r2q225a
tag @s add r2q225d
function eivar2:xp/award_pct {pct:1050}
scoreboard players add @s money 194
tellraw @s ["",{"text":"✔ Задание выполнено: ","color":"green"},{"text":"Зачистка: Затонувший жрец","color":"yellow","bold":true},{"text":"  +194 монет","color":"gold"}]
