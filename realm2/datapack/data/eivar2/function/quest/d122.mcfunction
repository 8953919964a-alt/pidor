tag @s remove r2q122a
tag @s add r2q122d
function eivar2:xp/award_pct {pct:2600}
scoreboard players add @s money 380
tellraw @s ["",{"text":"✔ Задание выполнено: ","color":"green"},{"text":"Охота: Чумной Алхимик","color":"red","bold":true},{"text":"  +380 монет","color":"gold"}]
