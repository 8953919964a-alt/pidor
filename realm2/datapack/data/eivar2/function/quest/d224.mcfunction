tag @s remove r2q224a
tag @s add r2q224d
function eivar2:xp/award_pct {pct:1050}
scoreboard players add @s money 190
tellraw @s ["",{"text":"✔ Задание выполнено: ","color":"green"},{"text":"Зачистка: Глубинный страж","color":"yellow","bold":true},{"text":"  +190 монет","color":"gold"}]
