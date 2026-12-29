tag @s remove r2q128a
tag @s add r2q128d
function eivar2:xp/award_pct {pct:2600}
scoreboard players add @s money 380
tellraw @s ["",{"text":"✔ Задание выполнено: ","color":"green"},{"text":"Охота: Кристальный Архонт","color":"red","bold":true},{"text":"  +380 монет","color":"gold"}]
