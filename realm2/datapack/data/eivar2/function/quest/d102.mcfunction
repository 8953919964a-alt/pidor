tag @s remove r2q102a
tag @s add r2q102d
function eivar2:xp/award_pct {pct:1050}
scoreboard players add @s money 182
tellraw @s ["",{"text":"✔ Задание выполнено: ","color":"green"},{"text":"Зачистка: Сумеречный ёж","color":"yellow","bold":true},{"text":"  +182 монет","color":"gold"}]
