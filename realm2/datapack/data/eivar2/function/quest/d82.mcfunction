tag @s remove r2q82a
tag @s add r2q82d
function eivar2:xp/award_pct {pct:1050}
scoreboard players add @s money 102
tellraw @s ["",{"text":"✔ Задание выполнено: ","color":"green"},{"text":"Зачистка: Тенистый скиталец","color":"yellow","bold":true},{"text":"  +102 монет","color":"gold"}]
