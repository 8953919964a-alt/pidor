execute as @a[distance=..24,gamemode=!spectator,gamemode=!creative] run function eivar:curse/on
execute if entity @s[tag=p2] run scoreboard players set #baroness ccd 12
execute unless entity @s[tag=p2] run scoreboard players set #baroness ccd 20
