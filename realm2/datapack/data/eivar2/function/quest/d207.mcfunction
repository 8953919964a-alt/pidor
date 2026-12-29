tag @s remove r2q207a
tag @s add r2q207d
function eivar2:xp/award_pct {pct:1050}
scoreboard players add @s money 122
tellraw @s ["",{"text":"✔ Задание выполнено: ","color":"green"},{"text":"Зачистка: Глубинный жрец","color":"yellow","bold":true},{"text":"  +122 монет","color":"gold"}]
