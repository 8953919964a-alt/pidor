tag @s remove r2q106a
tag @s add r2q106d
function eivar2:xp/award_pct {pct:1050}
scoreboard players add @s money 198
tellraw @s ["",{"text":"✔ Задание выполнено: ","color":"green"},{"text":"Зачистка: Сумеречный скиталец","color":"yellow","bold":true},{"text":"  +198 монет","color":"gold"}]
