tag @s remove r2q286a
tag @s add r2q286d
function eivar2:xp/award_pct {pct:1050}
scoreboard players add @s money 198
tellraw @s ["",{"text":"✔ Задание выполнено: ","color":"green"},{"text":"Зачистка: Бездонный прислужник","color":"yellow","bold":true},{"text":"  +198 монет","color":"gold"}]
