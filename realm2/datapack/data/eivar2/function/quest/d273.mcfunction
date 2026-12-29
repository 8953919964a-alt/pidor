tag @s remove r2q273a
tag @s add r2q273d
function eivar2:xp/award_pct {pct:1350}
scoreboard players add @s money 146
tellraw @s ["",{"text":"✔ Задание выполнено: ","color":"green"},{"text":"Зачистка: Бездонный владыка","color":"yellow","bold":true},{"text":"  +146 монет","color":"gold"}]
