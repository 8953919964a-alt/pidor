advancement revoke @s only eivar:node/copper
execute as @e[type=interaction,tag=n_copper,tag=ready,distance=..7,sort=nearest,limit=1] at @s run function eivar:node/take_copper
