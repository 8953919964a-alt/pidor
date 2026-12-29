tag @s remove r2q240a
tag @s add r2q240d
function eivar2:xp/award_pct {pct:350}
scoreboard players add @s money 110
tellraw @s ["",{"text":"✔ Задание выполнено: ","color":"green"},{"text":"Разведка: Глубинный Колодец","color":"green","bold":true},{"text":"  +110 монет","color":"gold"}]
