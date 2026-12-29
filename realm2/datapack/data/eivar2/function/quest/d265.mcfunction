tag @s remove r2q265a
tag @s add r2q265d
function eivar2:xp/award_pct {pct:1050}
scoreboard players add @s money 114
tellraw @s ["",{"text":"✔ Задание выполнено: ","color":"green"},{"text":"Зачистка: Багровый вестник","color":"yellow","bold":true},{"text":"  +114 монет","color":"gold"}]
