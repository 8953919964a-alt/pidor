tag @s remove r2q203a
tag @s add r2q203d
function eivar2:xp/award_pct {pct:1350}
scoreboard players add @s money 106
tellraw @s ["",{"text":"✔ Задание выполнено: ","color":"green"},{"text":"Зачистка: Глубинный моллюск","color":"yellow","bold":true},{"text":"  +106 монет","color":"gold"}]
