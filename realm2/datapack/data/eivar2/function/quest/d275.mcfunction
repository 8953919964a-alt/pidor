tag @s remove r2q275a
tag @s add r2q275d
function eivar2:xp/award_pct {pct:1050}
scoreboard players add @s money 154
tellraw @s ["",{"text":"✔ Задание выполнено: ","color":"green"},{"text":"Зачистка: Багровый лик","color":"yellow","bold":true},{"text":"  +154 монет","color":"gold"}]
