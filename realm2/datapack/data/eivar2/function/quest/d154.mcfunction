tag @s remove r2q154a
tag @s add r2q154d
function eivar2:xp/award_pct {pct:1050}
scoreboard players add @s money 150
tellraw @s ["",{"text":"✔ Задание выполнено: ","color":"green"},{"text":"Зачистка: Ледяной элементаль","color":"yellow","bold":true},{"text":"  +150 монет","color":"gold"}]
