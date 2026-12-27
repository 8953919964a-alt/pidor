# idle-reset stale boss stats
execute as @e[tag=b_shaman,limit=1] at @s unless entity @a[distance=..32] run attribute @s minecraft:max_health base set 253
execute as @e[tag=b_shaman,limit=1] at @s unless entity @a[distance=..32] run attribute @s minecraft:attack_damage base set 15.8
execute as @e[tag=b_shaman,limit=1] at @s unless entity @a[distance=..32] run attribute @s minecraft:armor base set 0
execute as @e[tag=b_shaman,limit=1] at @s unless entity @a[distance=..32] run attribute @s minecraft:armor_toughness base set 0
execute as @e[tag=b_shaman,limit=1] at @s unless entity @a[distance=..32] store result entity @s Health float 1 run attribute @s minecraft:max_health get 1
execute as @e[tag=b_shaman,limit=1] unless entity @s[x=-150,y=0,z=155,distance=..30] run tp @s -150 0 155
bossbar set eivar:shaman visible true
bossbar set eivar:shaman players @a[distance=..30]
execute store result score #h tmp run data get entity @e[tag=b_shaman,limit=1] Health
execute store result bossbar eivar:shaman value run scoreboard players get #h tmp
execute if score #h tmp matches ..126 as @e[tag=b_shaman,limit=1] unless entity @s[tag=rage] at @s run function eivar:boss/shaman/rage
scoreboard players add #shaman timer 1
execute if score #shaman timer matches 6 at @e[tag=b_shaman,limit=1] run particle minecraft:dust{color:[1.0,0.1,0.1],scale:2.0} ~ ~0.2 ~ 2.5 0.1 2.5 0 250 force
execute if score #shaman timer matches 6 at @e[tag=b_shaman,limit=1] run tellraw @a[distance=..12] ["",{"text":"Берегись удара! Отбеги!","color":"red","italic":false}]
execute if score #shaman timer matches 8 at @e[tag=b_shaman,limit=1] run function eivar:boss/shaman/slam
execute if score #shaman timer matches 13 at @e[tag=b_shaman,limit=1] run function eivar:boss/shaman/adds
execute if score #shaman timer matches 14.. run scoreboard players set #shaman timer 0
execute unless entity @a[distance=..40] run tp @e[tag=b_shaman] ~ -300 ~
execute if score #shaman timer matches 3 at @e[tag=b_shaman,limit=1] run function eivar:ab/shaman_ring
execute if score #shaman timer matches 11 at @e[tag=b_shaman,limit=1] run function eivar:ab/shaman_meteor
execute if score #shaman timer matches 2 unless entity @e[tag=totem] at @e[tag=b_shaman,limit=1] run function eivar:ab/totems
execute if score #shaman timer matches 5 if entity @e[tag=totem] as @e[tag=b_shaman,limit=1] at @s run function eivar:ab/heal
execute if score #shaman timer matches 8 if entity @e[tag=totem] as @e[tag=b_shaman,limit=1] at @s run function eivar:ab/heal
execute if score #shaman timer matches 12 if entity @e[tag=totem] as @e[tag=b_shaman,limit=1] at @s run function eivar:ab/heal
