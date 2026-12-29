tag @s remove r2q220a
tag @s add r2q220d
function eivar2:xp/award_pct {pct:1050}
scoreboard players add @s money 174
tellraw @s ["",{"text":"✔ Задание выполнено: ","color":"green"},{"text":"Зачистка: Глубинный ныряльщик","color":"yellow","bold":true},{"text":"  +174 монет","color":"gold"}]
