tag @s remove r2q267a
tag @s add r2q267d
function eivar2:xp/award_pct {pct:1050}
scoreboard players add @s money 122
tellraw @s ["",{"text":"✔ Задание выполнено: ","color":"green"},{"text":"Зачистка: Пустотный жнец","color":"yellow","bold":true},{"text":"  +122 монет","color":"gold"}]
