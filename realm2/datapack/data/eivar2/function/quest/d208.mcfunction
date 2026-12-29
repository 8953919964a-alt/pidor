tag @s remove r2q208a
tag @s add r2q208d
function eivar2:xp/award_pct {pct:1350}
scoreboard players add @s money 126
tellraw @s ["",{"text":"✔ Задание выполнено: ","color":"green"},{"text":"Зачистка: Затонувший ныряльщик","color":"yellow","bold":true},{"text":"  +126 монет","color":"gold"}]
