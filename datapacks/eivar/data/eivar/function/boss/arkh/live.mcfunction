# idle-reset stale boss stats
execute as @e[tag=b_arkh,limit=1] at @s unless entity @a[distance=..32] run attribute @s minecraft:max_health base set 634
execute as @e[tag=b_arkh,limit=1] at @s unless entity @a[distance=..32] run attribute @s minecraft:attack_damage base set 26.4
execute as @e[tag=b_arkh,limit=1] at @s unless entity @a[distance=..32] run attribute @s minecraft:armor base set 11
execute as @e[tag=b_arkh,limit=1] at @s unless entity @a[distance=..32] run attribute @s minecraft:armor_toughness base set 8
execute as @e[tag=b_arkh,limit=1] at @s unless entity @a[distance=..32] store result entity @s Health float 1 run attribute @s minecraft:max_health get 1
execute as @e[tag=b_arkh,limit=1] unless entity @s[x=152,y=0,z=-65,distance=..30] run tp @s 152 0 -65
execute store result score #by tmp run data get entity @e[tag=b_arkh,limit=1] Pos[1] 10
execute as @e[tag=b_arkh,limit=1] if score #by tmp matches ..-100 run attribute @s minecraft:max_health base set 634
execute as @e[tag=b_arkh,limit=1] if score #by tmp matches ..-100 run attribute @s minecraft:attack_damage base set 26.4
execute as @e[tag=b_arkh,limit=1] if score #by tmp matches ..-100 store result entity @s Health float 1 run attribute @s minecraft:max_health get 1
bossbar set eivar:arkh visible true
bossbar set eivar:arkh players @a[distance=..30]
execute store result score #h tmp run data get entity @e[tag=b_arkh,limit=1] Health
execute store result bossbar eivar:arkh value run scoreboard players get #h tmp
scoreboard players add #arkh timer 1
execute if score #arkh timer matches 6 at @e[tag=b_arkh,limit=1] run particle minecraft:dust{color:[1.0,0.1,0.1],scale:2.0} ~ ~0.2 ~ 2.5 0.1 2.5 0 250 force
execute if score #arkh timer matches 6 at @e[tag=b_arkh,limit=1] run tellraw @a[distance=..12] ["",{"text":"Берегись удара! Отбеги!","color":"red","italic":false}]
execute if score #arkh timer matches 8 at @e[tag=b_arkh,limit=1] run function eivar:boss/arkh/slam
execute if score #arkh timer matches 13 at @e[tag=b_arkh,limit=1] run function eivar:boss/arkh/adds
execute if score #arkh timer matches 14.. run scoreboard players set #arkh timer 0
execute unless entity @a[distance=..40] run tp @e[tag=b_arkh] ~ -300 ~
execute if score #arkh timer matches 3 at @e[tag=b_arkh,limit=1] run function eivar:ab/arkh_meteor
execute if score #arkh timer matches 11 at @e[tag=b_arkh,limit=1] run function eivar:ab/arkh_pull
execute store result score #h tmp run data get entity @e[tag=b_arkh,limit=1] Health
execute as @e[tag=b_arkh,limit=1] at @s run function eivar:arkh/live
execute unless entity @e[tag=b_arkh,limit=1] run kill @e[tag=seal_add]
execute as @e[tag=b_arkh,limit=1] at @s unless entity @a[scores={lvl=27..},distance=..30] run effect give @s resistance 3 4 true
execute at @e[tag=b_arkh,limit=1] as @a[distance=..30,scores={lvl=..26}] run title @s actionbar {"text":"Аркх неуязвим: нужен 27 уровень","color":"red","italic":false}
execute if score #arkh timer matches 11 run scoreboard players add #arkh cyc 1
execute if score #arkh timer matches 12 if score #arkh cyc matches 2.. at @e[tag=b_arkh,limit=1] run title @a[distance=..30] actionbar {"text":"☠ Сейчас будет Проклятье крови!","color":"dark_red","italic":false,"bold":true}
execute if score #arkh timer matches 13 if score #arkh cyc matches 2.. at @e[tag=b_arkh,limit=1] as @a[distance=..30] run function eivar:curse/on
execute if score #arkh timer matches 13 if score #arkh cyc matches 2.. run scoreboard players set #arkh cyc 0
