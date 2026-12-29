tag @s remove r2q36a
tag @s add r2q36d
function eivar2:xp/award_pct {pct:1050}
scoreboard players add @s money 158
tellraw @s ["",{"text":"✔ Задание выполнено: ","color":"green"},{"text":"Зачистка: Тлеющий пёс","color":"yellow","bold":true},{"text":"  +158 монет","color":"gold"}]
