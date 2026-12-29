tag @s remove r2q91a
tag @s add r2q91d
function eivar2:xp/award_pct {pct:1050}
scoreboard players add @s money 138
tellraw @s ["",{"text":"✔ Задание выполнено: ","color":"green"},{"text":"Зачистка: Мшистый охотник","color":"yellow","bold":true},{"text":"  +138 монет","color":"gold"}]
