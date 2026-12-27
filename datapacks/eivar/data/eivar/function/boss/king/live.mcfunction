# idle-reset stale boss stats
execute as @e[tag=b_king,limit=1] at @s unless entity @a[distance=..32] run attribute @s minecraft:max_health base set 422
execute as @e[tag=b_king,limit=1] at @s unless entity @a[distance=..32] run attribute @s minecraft:attack_damage base set 22.4
execute as @e[tag=b_king,limit=1] at @s unless entity @a[distance=..32] run attribute @s minecraft:armor base set 0
execute as @e[tag=b_king,limit=1] at @s unless entity @a[distance=..32] run attribute @s minecraft:armor_toughness base set 0
execute as @e[tag=b_king,limit=1] at @s unless entity @a[distance=..32] store result entity @s Health float 1 run attribute @s minecraft:max_health get 1
execute as @e[tag=b_king,limit=1] unless entity @s[x=0,y=-20,z=-160,distance=..30] run tp @s 0 -20 -160
bossbar set eivar:king visible true
bossbar set eivar:king players @a[distance=..30]
execute store result score #h tmp run data get entity @e[tag=b_king,limit=1] Health
execute store result bossbar eivar:king value run scoreboard players get #h tmp
execute if score #h tmp matches ..211 as @e[tag=b_king,limit=1] unless entity @s[tag=rage] at @s run function eivar:boss/king/rage
scoreboard players add #king timer 1
execute if score #king timer matches 6 at @e[tag=b_king,limit=1] run particle minecraft:dust{color:[1.0,0.1,0.1],scale:2.0} ~ ~0.2 ~ 2.5 0.1 2.5 0 250 force
execute if score #king timer matches 6 at @e[tag=b_king,limit=1] run tellraw @a[distance=..12] ["",{"text":"Берегись удара! Отбеги!","color":"red","italic":false}]
execute if score #king timer matches 8 at @e[tag=b_king,limit=1] run function eivar:boss/king/slam
execute if score #king timer matches 13 at @e[tag=b_king,limit=1] run function eivar:boss/king/adds
execute if score #king timer matches 14.. run scoreboard players set #king timer 0
execute unless entity @a[distance=..40] run tp @e[tag=b_king] ~ -300 ~
execute if score #king timer matches 3 at @e[tag=b_king,limit=1] run function eivar:ab/king_beam
execute if score #king timer matches 11 at @e[tag=b_king,limit=1] run function eivar:ab/king_heal
execute if score #king timer matches 11 run scoreboard players add #king cyc 1
execute if score #king timer matches 12 if score #king cyc matches 2.. at @e[tag=b_king,limit=1] run title @a[distance=..30] actionbar {"text":"☠ Сейчас будет Проклятье крови!","color":"dark_red","italic":false,"bold":true}
execute if score #king timer matches 13 if score #king cyc matches 2.. at @e[tag=b_king,limit=1] as @a[distance=..30] run function eivar:curse/on
execute if score #king timer matches 13 if score #king cyc matches 2.. run scoreboard players set #king cyc 0
