advancement revoke @s only eiv2:combat/hurt_entity
tag @s add e2_atk
execute as @e[tag=e2_mob,sort=nearest,limit=1,distance=..8] run function eiv2:combat_hit
tag @s remove e2_atk
