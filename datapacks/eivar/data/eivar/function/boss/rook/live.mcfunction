# idle-reset stale boss stats
execute as @e[tag=b_rook,limit=1] at @s unless entity @a[distance=..32] run attribute @s minecraft:max_health base set 317
execute as @e[tag=b_rook,limit=1] at @s unless entity @a[distance=..32] run attribute @s minecraft:attack_damage base set 7.9
execute as @e[tag=b_rook,limit=1] at @s unless entity @a[distance=..32] run attribute @s minecraft:armor base set 0
execute as @e[tag=b_rook,limit=1] at @s unless entity @a[distance=..32] run attribute @s minecraft:armor_toughness base set 0
execute as @e[tag=b_rook,limit=1] at @s unless entity @a[distance=..32] store result entity @s Health float 1 run attribute @s minecraft:max_health get 1
execute as @e[tag=b_rook,limit=1] unless entity @s[x=118,y=0,z=130,distance=..30] run tp @s 118 0 130
execute store result score #by tmp run data get entity @e[tag=b_rook,limit=1] Pos[1] 10
execute as @e[tag=b_rook,limit=1] if score #by tmp matches ..-100 run attribute @s minecraft:max_health base set 317
execute as @e[tag=b_rook,limit=1] if score #by tmp matches ..-100 run attribute @s minecraft:attack_damage base set 7.9
execute as @e[tag=b_rook,limit=1] if score #by tmp matches ..-100 store result entity @s Health float 1 run attribute @s minecraft:max_health get 1
bossbar set eivar:rook visible true
bossbar set eivar:rook players @a[distance=..30]
execute store result score #h tmp run data get entity @e[tag=b_rook,limit=1] Health
execute store result bossbar eivar:rook value run scoreboard players get #h tmp
execute if score #h tmp matches ..158 as @e[tag=b_rook,limit=1] unless entity @s[tag=rage] at @s run function eivar:boss/rook/rage
scoreboard players add #rook timer 1
execute if score #rook timer matches 6 at @e[tag=b_rook,limit=1] run particle minecraft:dust{color:[1.0,0.1,0.1],scale:2.0} ~ ~0.2 ~ 2.5 0.1 2.5 0 250 force
execute if score #rook timer matches 6 at @e[tag=b_rook,limit=1] run tellraw @a[distance=..12] ["",{"text":"Берегись удара! Отбеги!","color":"red","italic":false}]
execute if score #rook timer matches 8 at @e[tag=b_rook,limit=1] run function eivar:boss/rook/slam
execute if score #rook timer matches 13 at @e[tag=b_rook,limit=1] run function eivar:boss/rook/adds
execute if score #rook timer matches 14.. run scoreboard players set #rook timer 0
execute unless entity @a[distance=..40] run tp @e[tag=b_rook] ~ -300 ~
execute if score #rook timer matches 3 at @e[tag=b_rook,limit=1] run function eivar:ab/rook_dash
execute if score #rook timer matches 11 at @e[tag=b_rook,limit=1] run function eivar:ab/rook_meteor
