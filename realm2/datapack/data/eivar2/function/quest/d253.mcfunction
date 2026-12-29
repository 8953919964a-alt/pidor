tag @s remove r2q253a
tag @s add r2q253d
function eivar2:xp/award_pct {pct:2600}
scoreboard players add @s money 460
tellraw @s ["",{"text":"✔ Задание выполнено: ","color":"green"},{"text":"Охота: Багровый Немой Судья","color":"red","bold":true},{"text":"  +460 монет","color":"gold"}]
