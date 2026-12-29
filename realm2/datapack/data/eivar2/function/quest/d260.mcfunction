tag @s remove r2q260a
tag @s add r2q260d
function eivar2:xp/award_pct {pct:1050}
scoreboard players add @s money 94
tellraw @s ["",{"text":"✔ Задание выполнено: ","color":"green"},{"text":"Зачистка: Бездонный эхо","color":"yellow","bold":true},{"text":"  +94 монет","color":"gold"}]
