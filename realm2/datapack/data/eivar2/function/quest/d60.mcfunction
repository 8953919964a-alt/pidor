tag @s remove r2q60a
tag @s add r2q60d
function eivar2:xp/award_pct {pct:350}
scoreboard players add @s money 110
tellraw @s ["",{"text":"✔ Задание выполнено: ","color":"green"},{"text":"Разведка: Тлеющий Мост","color":"green","bold":true},{"text":"  +110 монет","color":"gold"}]
