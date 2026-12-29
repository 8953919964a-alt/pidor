tag @s remove r2q149a
tag @s add r2q149d
function eivar2:xp/award_pct {pct:1050}
scoreboard players add @s money 130
tellraw @s ["",{"text":"✔ Задание выполнено: ","color":"green"},{"text":"Зачистка: Кристальный инквизитор","color":"yellow","bold":true},{"text":"  +130 монет","color":"gold"}]
