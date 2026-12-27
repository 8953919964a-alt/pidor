# idle-reset stale boss stats
execute as @e[tag=b_rena,limit=1] at @s unless entity @a[distance=..32] run attribute @s minecraft:max_health base set 845
execute as @e[tag=b_rena,limit=1] at @s unless entity @a[distance=..32] run attribute @s minecraft:attack_damage base set 13.2
execute as @e[tag=b_rena,limit=1] at @s unless entity @a[distance=..32] run attribute @s minecraft:armor base set 0
execute as @e[tag=b_rena,limit=1] at @s unless entity @a[distance=..32] run attribute @s minecraft:armor_toughness base set 0
execute as @e[tag=b_rena,limit=1] at @s unless entity @a[distance=..32] store result entity @s Health float 1 run attribute @s minecraft:max_health get 1
execute as @e[tag=b_rena,limit=1] unless entity @s[x=-144,y=0,z=34,distance=..30] run tp @s -144 0 34
bossbar set eivar:rena visible true
bossbar set eivar:rena players @a[distance=..30]
execute store result score #h tmp run data get entity @e[tag=b_rena,limit=1] Health
execute store result bossbar eivar:rena value run scoreboard players get #h tmp
execute if score #h tmp matches ..422 as @e[tag=b_rena,limit=1] unless entity @s[tag=rage] at @s run function eivar:boss/rena/rage
scoreboard players add #rena timer 1
execute if score #rena timer matches 6 at @e[tag=b_rena,limit=1] run particle minecraft:dust{color:[1.0,0.1,0.1],scale:2.0} ~ ~0.2 ~ 2.5 0.1 2.5 0 250 force
execute if score #rena timer matches 6 at @e[tag=b_rena,limit=1] run tellraw @a[distance=..12] ["",{"text":"Берегись удара! Отбеги!","color":"red","italic":false}]
execute if score #rena timer matches 8 at @e[tag=b_rena,limit=1] run function eivar:boss/rena/slam
execute if score #rena timer matches 13 at @e[tag=b_rena,limit=1] run function eivar:boss/rena/adds
execute if score #rena timer matches 14.. run scoreboard players set #rena timer 0
execute unless entity @a[distance=..40] run tp @e[tag=b_rena] ~ -300 ~
execute if score #rena timer matches 3 at @e[tag=b_rena,limit=1] run function eivar:ab/rena_dash
execute if score #rena timer matches 11 at @e[tag=b_rena,limit=1] run function eivar:ab/rena_beam
