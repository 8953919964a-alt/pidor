tag @s remove r2q19a
tag @s add r2q19d
function eivar2:xp/award_pct {pct:1050}
scoreboard players add @s money 90
tellraw @s ["",{"text":"✔ Задание выполнено: ","color":"green"},{"text":"Зачистка: Пепельный скиталец","color":"yellow","bold":true},{"text":"  +90 монет","color":"gold"}]
