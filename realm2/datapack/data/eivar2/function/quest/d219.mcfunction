tag @s remove r2q219a
tag @s add r2q219d
function eivar2:xp/award_pct {pct:1050}
scoreboard players add @s money 170
tellraw @s ["",{"text":"✔ Задание выполнено: ","color":"green"},{"text":"Зачистка: Коралловый собиратель","color":"yellow","bold":true},{"text":"  +170 монет","color":"gold"}]
