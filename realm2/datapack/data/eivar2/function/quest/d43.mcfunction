tag @s remove r2q43a
tag @s add r2q43d
function eivar2:xp/award_pct {pct:1350}
scoreboard players add @s money 186
tellraw @s ["",{"text":"✔ Задание выполнено: ","color":"green"},{"text":"Зачистка: Выжженный костогрыз","color":"yellow","bold":true},{"text":"  +186 монет","color":"gold"}]
