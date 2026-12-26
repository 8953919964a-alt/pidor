particle minecraft:end_rod ~ ~ ~ 0.05 0.05 0.05 0 2 force
scoreboard players add #ray tmp 1
execute positioned ~-0.6 ~-0.6 ~-0.6 if entity @e[tag=mob,dx=0.2,dy=0.2,dz=0.2] positioned ~0.6 ~0.6 ~0.6 run return run function eivar:skill/bolt_hit
execute unless block ~ ~ ~ #minecraft:replaceable run return run function eivar:skill/bolt_hit
execute if score #ray tmp matches ..35 positioned ^ ^ ^0.6 run return run function eivar:skill/bolt_ray
function eivar:skill/bolt_hit
