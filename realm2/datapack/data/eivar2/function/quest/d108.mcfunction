tag @s remove r2q108a
tag @s add r2q108d
function eivar2:xp/award_pct {pct:1350}
scoreboard players add @s money 206
tellraw @s ["",{"text":"✔ Задание выполнено: ","color":"green"},{"text":"Зачистка: Тенистый ёж","color":"yellow","bold":true},{"text":"  +206 монет","color":"gold"}]
