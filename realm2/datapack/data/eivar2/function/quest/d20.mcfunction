tag @s remove r2q20a
tag @s add r2q20d
function eivar2:xp/award_pct {pct:1050}
scoreboard players add @s money 94
tellraw @s ["",{"text":"✔ Задание выполнено: ","color":"green"},{"text":"Зачистка: Пепельный шаман","color":"yellow","bold":true},{"text":"  +94 монет","color":"gold"}]
