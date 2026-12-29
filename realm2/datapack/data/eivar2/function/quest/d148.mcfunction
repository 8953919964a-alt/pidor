tag @s remove r2q148a
tag @s add r2q148d
function eivar2:xp/award_pct {pct:1350}
scoreboard players add @s money 126
tellraw @s ["",{"text":"✔ Задание выполнено: ","color":"green"},{"text":"Зачистка: Кристальный элементаль","color":"yellow","bold":true},{"text":"  +126 монет","color":"gold"}]
