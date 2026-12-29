tag @s remove r2q93a
tag @s add r2q93d
function eivar2:xp/award_pct {pct:1350}
scoreboard players add @s money 146
tellraw @s ["",{"text":"✔ Задание выполнено: ","color":"green"},{"text":"Зачистка: Сумеречный дровосек","color":"yellow","bold":true},{"text":"  +146 монет","color":"gold"}]
