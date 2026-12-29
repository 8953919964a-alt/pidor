tag @s remove r2q195a
tag @s add r2q195d
function eivar2:xp/award_pct {pct:2600}
scoreboard players add @s money 420
tellraw @s ["",{"text":"✔ Задание выполнено: ","color":"green"},{"text":"Охота: Глубинный Владыка Глубин","color":"red","bold":true},{"text":"  +420 монет","color":"gold"}]
