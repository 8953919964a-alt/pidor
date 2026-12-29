tag @s remove r2q161a
tag @s add r2q161d
function eivar2:xp/award_pct {pct:1050}
scoreboard players add @s money 178
tellraw @s ["",{"text":"✔ Задание выполнено: ","color":"green"},{"text":"Зачистка: Кристальный звонник","color":"yellow","bold":true},{"text":"  +178 монет","color":"gold"}]
