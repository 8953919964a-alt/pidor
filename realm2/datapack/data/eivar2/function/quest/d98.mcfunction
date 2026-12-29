tag @s remove r2q98a
tag @s add r2q98d
function eivar2:xp/award_pct {pct:1350}
scoreboard players add @s money 166
tellraw @s ["",{"text":"✔ Задание выполнено: ","color":"green"},{"text":"Зачистка: Тенистый волк","color":"yellow","bold":true},{"text":"  +166 монет","color":"gold"}]
