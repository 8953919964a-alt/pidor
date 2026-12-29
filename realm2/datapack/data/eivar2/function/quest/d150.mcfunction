tag @s remove r2q150a
tag @s add r2q150d
function eivar2:xp/award_pct {pct:1050}
scoreboard players add @s money 134
tellraw @s ["",{"text":"✔ Задание выполнено: ","color":"green"},{"text":"Зачистка: Ледяной снеговик","color":"yellow","bold":true},{"text":"  +134 монет","color":"gold"}]
