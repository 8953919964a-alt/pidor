tag @s remove r2q155a
tag @s add r2q155d
function eivar2:xp/award_pct {pct:1050}
scoreboard players add @s money 154
tellraw @s ["",{"text":"✔ Задание выполнено: ","color":"green"},{"text":"Зачистка: Ледяной инквизитор","color":"yellow","bold":true},{"text":"  +154 монет","color":"gold"}]
