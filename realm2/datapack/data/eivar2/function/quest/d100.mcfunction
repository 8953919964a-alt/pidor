tag @s remove r2q100a
tag @s add r2q100d
function eivar2:xp/award_pct {pct:1050}
scoreboard players add @s money 174
tellraw @s ["",{"text":"✔ Задание выполнено: ","color":"green"},{"text":"Зачистка: Мшистый стражник","color":"yellow","bold":true},{"text":"  +174 монет","color":"gold"}]
