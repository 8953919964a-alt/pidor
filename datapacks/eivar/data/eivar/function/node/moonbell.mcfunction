advancement revoke @s only eivar:node/moonbell
execute as @e[type=interaction,tag=n_moonbell,tag=ready,distance=..7,sort=nearest,limit=1] at @s run function eivar:node/take_moonbell
