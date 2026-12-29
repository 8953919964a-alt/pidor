tag @s remove r2q83a
tag @s add r2q83d
function eivar2:xp/award_pct {pct:1350}
scoreboard players add @s money 106
tellraw @s ["",{"text":"✔ Задание выполнено: ","color":"green"},{"text":"Зачистка: Мшистый леший","color":"yellow","bold":true},{"text":"  +106 монет","color":"gold"}]
