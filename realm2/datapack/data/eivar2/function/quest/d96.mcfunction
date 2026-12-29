tag @s remove r2q96a
tag @s add r2q96d
function eivar2:xp/award_pct {pct:1050}
scoreboard players add @s money 158
tellraw @s ["",{"text":"✔ Задание выполнено: ","color":"green"},{"text":"Зачистка: Мшистый ворон","color":"yellow","bold":true},{"text":"  +158 монет","color":"gold"}]
