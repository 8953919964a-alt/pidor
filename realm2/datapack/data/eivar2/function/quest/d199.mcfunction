tag @s remove r2q199a
tag @s add r2q199d
function eivar2:xp/award_pct {pct:1050}
scoreboard players add @s money 90
tellraw @s ["",{"text":"✔ Задание выполнено: ","color":"green"},{"text":"Зачистка: Затонувший утопленник","color":"yellow","bold":true},{"text":"  +90 монет","color":"gold"}]
