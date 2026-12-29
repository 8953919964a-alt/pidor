tag @s remove r2q163a
tag @s add r2q163d
function eivar2:xp/award_pct {pct:1350}
scoreboard players add @s money 186
tellraw @s ["",{"text":"✔ Задание выполнено: ","color":"green"},{"text":"Зачистка: Ледяной кристалл","color":"yellow","bold":true},{"text":"  +186 монет","color":"gold"}]
