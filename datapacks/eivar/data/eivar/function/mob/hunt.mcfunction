scoreboard players remove @s[scores={bite=1..}] bite 1
execute if entity @a[distance=..1.8,gamemode=!spectator,gamemode=!creative] run function eivar:mob/bite
execute unless entity @a[distance=..1.8,gamemode=!spectator,gamemode=!creative] facing entity @p[gamemode=!spectator,gamemode=!creative] feet rotated ~ 0 if block ^ ^0.2 ^0.7 #minecraft:replaceable run tp @s ^ ^ ^0.14 ~ ~
