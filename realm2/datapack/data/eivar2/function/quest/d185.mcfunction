tag @s remove r2q185a
tag @s add r2q185d
function eivar2:xp/award_pct {pct:2600}
scoreboard players add @s money 420
tellraw @s ["",{"text":"✔ Задание выполнено: ","color":"green"},{"text":"Охота: Затонувший Левиафан","color":"red","bold":true},{"text":"  +420 монет","color":"gold"}]
