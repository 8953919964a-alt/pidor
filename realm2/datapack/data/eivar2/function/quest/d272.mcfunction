tag @s remove r2q272a
tag @s add r2q272d
function eivar2:xp/award_pct {pct:1050}
scoreboard players add @s money 142
tellraw @s ["",{"text":"✔ Задание выполнено: ","color":"green"},{"text":"Зачистка: Бездонный тиран","color":"yellow","bold":true},{"text":"  +142 монет","color":"gold"}]
