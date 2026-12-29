tag @s remove r2q218a
tag @s add r2q218d
function eivar2:xp/award_pct {pct:1350}
scoreboard players add @s money 166
tellraw @s ["",{"text":"✔ Задание выполнено: ","color":"green"},{"text":"Зачистка: Коралловый страж","color":"yellow","bold":true},{"text":"  +166 монет","color":"gold"}]
