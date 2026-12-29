tag @s remove r2q238a
tag @s add r2q238d
function eivar2:xp/award_pct {pct:350}
scoreboard players add @s money 94
tellraw @s ["",{"text":"✔ Задание выполнено: ","color":"green"},{"text":"Разведка: Приливная Башня","color":"green","bold":true},{"text":"  +94 монет","color":"gold"}]
