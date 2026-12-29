tag @s remove r2q78a
tag @s add r2q78d
function eivar2:xp/award_pct {pct:2600}
scoreboard players add @s money 340
tellraw @s ["",{"text":"✔ Задание выполнено: ","color":"green"},{"text":"Охота: Смолистый Владыка Чащи","color":"red","bold":true},{"text":"  +340 монет","color":"gold"}]
