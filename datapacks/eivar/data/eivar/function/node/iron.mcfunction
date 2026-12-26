advancement revoke @s only eivar:node/iron
execute as @e[type=interaction,tag=n_iron,tag=ready,distance=..7,sort=nearest,limit=1] at @s run function eivar:node/take_iron
