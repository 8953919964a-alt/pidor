tag @s remove r2q8a
tag @s add r2q8d
function eivar2:xp/award_pct {pct:2600}
scoreboard players add @s money 300
tellraw @s ["",{"text":"✔ Задание выполнено: ","color":"green"},{"text":"Охота: Пепельный Иерарх","color":"red","bold":true},{"text":"  +300 монет","color":"gold"}]
