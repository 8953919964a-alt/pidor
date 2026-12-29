tag @s remove r2q141a
tag @s add r2q141d
function eivar2:xp/award_pct {pct:1050}
scoreboard players add @s money 98
tellraw @s ["",{"text":"✔ Задание выполнено: ","color":"green"},{"text":"Зачистка: Ледяной стрелок","color":"yellow","bold":true},{"text":"  +98 монет","color":"gold"}]
