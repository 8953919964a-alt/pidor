tag @s remove r2q175a
tag @s add r2q175d
function eivar2:xp/award_pct {pct:350}
scoreboard players add @s money 70
tellraw @s ["",{"text":"✔ Задание выполнено: ","color":"green"},{"text":"Разведка: Стеклянный Перевал","color":"green","bold":true},{"text":"  +70 монет","color":"gold"}]
