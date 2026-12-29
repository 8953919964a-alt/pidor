tag @s remove r2q147a
tag @s add r2q147d
function eivar2:xp/award_pct {pct:1050}
scoreboard players add @s money 122
tellraw @s ["",{"text":"✔ Задание выполнено: ","color":"green"},{"text":"Зачистка: Кварцевый стрелок","color":"yellow","bold":true},{"text":"  +122 монет","color":"gold"}]
