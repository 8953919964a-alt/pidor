tag @s remove r2q268a
tag @s add r2q268d
function eivar2:xp/award_pct {pct:1350}
scoreboard players add @s money 126
tellraw @s ["",{"text":"✔ Задание выполнено: ","color":"green"},{"text":"Зачистка: Бездонный глашатай","color":"yellow","bold":true},{"text":"  +126 монет","color":"gold"}]
