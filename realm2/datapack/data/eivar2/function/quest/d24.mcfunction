tag @s remove r2q24a
tag @s add r2q24d
function eivar2:xp/award_pct {pct:1050}
scoreboard players add @s money 110
tellraw @s ["",{"text":"✔ Задание выполнено: ","color":"green"},{"text":"Зачистка: Пепельный пёс","color":"yellow","bold":true},{"text":"  +110 монет","color":"gold"}]
