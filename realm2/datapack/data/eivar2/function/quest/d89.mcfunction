tag @s remove r2q89a
tag @s add r2q89d
function eivar2:xp/award_pct {pct:1050}
scoreboard players add @s money 130
tellraw @s ["",{"text":"✔ Задание выполнено: ","color":"green"},{"text":"Зачистка: Сумеречный тенек","color":"yellow","bold":true},{"text":"  +130 монет","color":"gold"}]
