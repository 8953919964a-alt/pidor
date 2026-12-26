tag @e[tag=bspin] remove bspin
title @a[distance=..20] actionbar {"text":"⚠ Кровавая вертушка Баронессы!","color":"red","italic":false,"bold":true}
execute as @p[distance=..18,gamemode=!spectator,gamemode=!creative] run tag @s add bspin
execute at @s positioned ~ ~10 ~ run tp @e[tag=bspin,limit=1] ~ ~ ~
effect give @e[tag=bspin,limit=1] levitation 3 0 true
scoreboard players set #baroness spin 3
particle minecraft:dust{color:[0.8,0.0,0.0],scale:1.5} ~ ~2 ~ 1 1 1 0 60 force
playsound minecraft:entity.warden.sonic_boom hostile @a ~ ~ ~ 0.7 1.2
