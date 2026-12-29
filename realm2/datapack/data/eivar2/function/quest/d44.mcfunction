tag @s remove r2q44a
tag @s add r2q44d
function eivar2:xp/award_pct {pct:1050}
scoreboard players add @s money 190
tellraw @s ["",{"text":"✔ Задание выполнено: ","color":"green"},{"text":"Зачистка: Тлеющий грызун","color":"yellow","bold":true},{"text":"  +190 монет","color":"gold"}]
