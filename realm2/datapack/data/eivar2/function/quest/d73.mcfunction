tag @s remove r2q73a
tag @s add r2q73d
function eivar2:xp/award_pct {pct:2600}
scoreboard players add @s money 340
tellraw @s ["",{"text":"✔ Задание выполнено: ","color":"green"},{"text":"Охота: Мшистый Прядильщик","color":"red","bold":true},{"text":"  +340 монет","color":"gold"}]
