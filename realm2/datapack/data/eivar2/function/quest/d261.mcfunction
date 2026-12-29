tag @s remove r2q261a
tag @s add r2q261d
function eivar2:xp/award_pct {pct:1050}
scoreboard players add @s money 98
tellraw @s ["",{"text":"✔ Задание выполнено: ","color":"green"},{"text":"Зачистка: Багровый жнец","color":"yellow","bold":true},{"text":"  +98 монет","color":"gold"}]
