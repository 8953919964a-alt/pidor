tag @s remove r2q282a
tag @s add r2q282d
function eivar2:xp/award_pct {pct:1050}
scoreboard players add @s money 182
tellraw @s ["",{"text":"✔ Задание выполнено: ","color":"green"},{"text":"Зачистка: Бездонный разлом","color":"yellow","bold":true},{"text":"  +182 монет","color":"gold"}]
