tag @s remove r2q101a
tag @s add r2q101d
function eivar2:xp/award_pct {pct:1050}
scoreboard players add @s money 178
tellraw @s ["",{"text":"✔ Задание выполнено: ","color":"green"},{"text":"Зачистка: Сумеречный леший","color":"yellow","bold":true},{"text":"  +178 монет","color":"gold"}]
