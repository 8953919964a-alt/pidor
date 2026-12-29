tag @s remove r2q295a
tag @s add r2q295d
function eivar2:xp/award_pct {pct:350}
scoreboard players add @s money 70
tellraw @s ["",{"text":"✔ Задание выполнено: ","color":"green"},{"text":"Разведка: Разлом Бездны","color":"green","bold":true},{"text":"  +70 монет","color":"gold"}]
