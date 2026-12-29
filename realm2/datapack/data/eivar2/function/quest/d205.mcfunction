tag @s remove r2q205a
tag @s add r2q205d
function eivar2:xp/award_pct {pct:1050}
scoreboard players add @s money 114
tellraw @s ["",{"text":"✔ Задание выполнено: ","color":"green"},{"text":"Зачистка: Коралловый утопленник","color":"yellow","bold":true},{"text":"  +114 монет","color":"gold"}]
