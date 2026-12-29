tag @s remove r2q159a
tag @s add r2q159d
function eivar2:xp/award_pct {pct:1050}
scoreboard players add @s money 170
tellraw @s ["",{"text":"✔ Задание выполнено: ","color":"green"},{"text":"Зачистка: Ледяной легионер","color":"yellow","bold":true},{"text":"  +170 монет","color":"gold"}]
