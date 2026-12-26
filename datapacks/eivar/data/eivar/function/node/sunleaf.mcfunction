advancement revoke @s only eivar:node/sunleaf
execute as @e[type=interaction,tag=n_sunleaf,tag=ready,distance=..7,sort=nearest,limit=1] at @s run function eivar:node/take_sunleaf
