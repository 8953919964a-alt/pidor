tag @s remove r2q266a
tag @s add r2q266d
function eivar2:xp/award_pct {pct:1050}
scoreboard players add @s money 118
tellraw @s ["",{"text":"✔ Задание выполнено: ","color":"green"},{"text":"Зачистка: Багровый эхо","color":"yellow","bold":true},{"text":"  +118 монет","color":"gold"}]
