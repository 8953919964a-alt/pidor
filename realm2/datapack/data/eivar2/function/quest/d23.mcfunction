tag @s remove r2q23a
tag @s add r2q23d
function eivar2:xp/award_pct {pct:1350}
scoreboard players add @s money 106
tellraw @s ["",{"text":"✔ Задание выполнено: ","color":"green"},{"text":"Зачистка: Тлеющий бродяга","color":"yellow","bold":true},{"text":"  +106 монет","color":"gold"}]
