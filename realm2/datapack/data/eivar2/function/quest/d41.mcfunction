tag @s remove r2q41a
tag @s add r2q41d
function eivar2:xp/award_pct {pct:1050}
scoreboard players add @s money 178
tellraw @s ["",{"text":"✔ Задание выполнено: ","color":"green"},{"text":"Зачистка: Пепельный бродяга","color":"yellow","bold":true},{"text":"  +178 монет","color":"gold"}]
