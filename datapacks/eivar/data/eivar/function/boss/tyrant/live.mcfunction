# idle-reset stale boss stats
execute as @e[tag=b_tyrant,limit=1] at @s unless entity @a[distance=..32] run attribute @s minecraft:max_health base set 338
execute as @e[tag=b_tyrant,limit=1] at @s unless entity @a[distance=..32] run attribute @s minecraft:attack_damage base set 19.8
execute as @e[tag=b_tyrant,limit=1] at @s unless entity @a[distance=..32] run attribute @s minecraft:armor base set 16
execute as @e[tag=b_tyrant,limit=1] at @s unless entity @a[distance=..32] run attribute @s minecraft:armor_toughness base set 6
execute as @e[tag=b_tyrant,limit=1] at @s unless entity @a[distance=..32] store result entity @s Health float 1 run attribute @s minecraft:max_health get 1
execute as @e[tag=b_tyrant,limit=1] unless entity @s[x=135,y=0,z=-155,distance=..30] run tp @s 135 0 -155
bossbar set eivar:tyrant visible true
bossbar set eivar:tyrant players @a[distance=..30]
execute store result score #h tmp run data get entity @e[tag=b_tyrant,limit=1] Health
execute store result bossbar eivar:tyrant value run scoreboard players get #h tmp
execute if score #h tmp matches ..169 as @e[tag=b_tyrant,limit=1] unless entity @s[tag=rage] at @s run function eivar:boss/tyrant/rage
scoreboard players add #tyrant timer 1
execute if score #tyrant timer matches 6 at @e[tag=b_tyrant,limit=1] run particle minecraft:dust{color:[1.0,0.1,0.1],scale:2.0} ~ ~0.2 ~ 2.5 0.1 2.5 0 250 force
execute if score #tyrant timer matches 6 at @e[tag=b_tyrant,limit=1] run tellraw @a[distance=..12] ["",{"text":"Берегись удара! Отбеги!","color":"red","italic":false}]
execute if score #tyrant timer matches 8 at @e[tag=b_tyrant,limit=1] run function eivar:boss/tyrant/slam
execute if score #tyrant timer matches 13 at @e[tag=b_tyrant,limit=1] run function eivar:boss/tyrant/adds
execute if score #tyrant timer matches 14.. run scoreboard players set #tyrant timer 0
execute unless entity @a[distance=..40] run tp @e[tag=b_tyrant] ~ -300 ~
execute if score #tyrant timer matches 3 at @e[tag=b_tyrant,limit=1] run function eivar:ab/tyrant_ring
execute if score #tyrant timer matches 11 at @e[tag=b_tyrant,limit=1] run function eivar:ab/tyrant_meteor
execute if score #tyrant timer matches 11 run scoreboard players add #tyrant cyc 1
execute if score #tyrant timer matches 12 if score #tyrant cyc matches 2.. at @e[tag=b_tyrant,limit=1] run title @a[distance=..30] actionbar {"text":"☠ Сейчас будет Проклятье крови!","color":"dark_red","italic":false,"bold":true}
execute if score #tyrant timer matches 13 if score #tyrant cyc matches 2.. at @e[tag=b_tyrant,limit=1] as @a[distance=..30] run function eivar:curse/on
execute if score #tyrant timer matches 13 if score #tyrant cyc matches 2.. run scoreboard players set #tyrant cyc 0
