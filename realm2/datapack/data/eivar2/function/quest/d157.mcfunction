tag @s remove r2q157a
tag @s add r2q157d
function eivar2:xp/award_pct {pct:1050}
scoreboard players add @s money 162
tellraw @s ["",{"text":"✔ Задание выполнено: ","color":"green"},{"text":"Зачистка: Кристальный кристалл","color":"yellow","bold":true},{"text":"  +162 монет","color":"gold"}]
