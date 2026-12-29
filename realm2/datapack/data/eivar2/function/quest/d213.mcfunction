tag @s remove r2q213a
tag @s add r2q213d
function eivar2:xp/award_pct {pct:1350}
scoreboard players add @s money 146
tellraw @s ["",{"text":"✔ Задание выполнено: ","color":"green"},{"text":"Зачистка: Затонувший собиратель","color":"yellow","bold":true},{"text":"  +146 монет","color":"gold"}]
