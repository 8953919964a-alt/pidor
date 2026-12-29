tag @s remove r2q143a
tag @s add r2q143d
function eivar2:xp/award_pct {pct:1350}
scoreboard players add @s money 106
tellraw @s ["",{"text":"✔ Задание выполнено: ","color":"green"},{"text":"Зачистка: Кварцевый звонник","color":"yellow","bold":true},{"text":"  +106 монет","color":"gold"}]
