tag @s remove r2q167a
tag @s add r2q167d
function eivar2:xp/award_pct {pct:1050}
scoreboard players add @s money 202
tellraw @s ["",{"text":"✔ Задание выполнено: ","color":"green"},{"text":"Зачистка: Ледяной звонник","color":"yellow","bold":true},{"text":"  +202 монет","color":"gold"}]
