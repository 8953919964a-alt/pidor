tag @s remove r2q162a
tag @s add r2q162d
function eivar2:xp/award_pct {pct:1050}
scoreboard players add @s money 182
tellraw @s ["",{"text":"✔ Задание выполнено: ","color":"green"},{"text":"Зачистка: Кристальный вихрь","color":"yellow","bold":true},{"text":"  +182 монет","color":"gold"}]
