tag @s remove r2q248a
tag @s add r2q248d
function eivar2:xp/award_pct {pct:2600}
scoreboard players add @s money 460
tellraw @s ["",{"text":"✔ Задание выполнено: ","color":"green"},{"text":"Охота: Бездонный Эхо Эйвара","color":"red","bold":true},{"text":"  +460 монет","color":"gold"}]
