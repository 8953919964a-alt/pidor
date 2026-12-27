# idle-reset stale boss stats
execute as @e[tag=b_plague,limit=1] at @s unless entity @a[distance=..32] run attribute @s minecraft:max_health base set 317
execute as @e[tag=b_plague,limit=1] at @s unless entity @a[distance=..32] run attribute @s minecraft:attack_damage base set 17.2
execute as @e[tag=b_plague,limit=1] at @s unless entity @a[distance=..32] run attribute @s minecraft:armor base set 0
execute as @e[tag=b_plague,limit=1] at @s unless entity @a[distance=..32] run attribute @s minecraft:armor_toughness base set 0
execute as @e[tag=b_plague,limit=1] at @s unless entity @a[distance=..32] store result entity @s Health float 1 run attribute @s minecraft:max_health get 1
execute as @e[tag=b_plague,limit=1] unless entity @s[x=155,y=0,z=50,distance=..30] run tp @s 155 0 50
bossbar set eivar:plague visible true
bossbar set eivar:plague players @a[distance=..30]
execute store result score #h tmp run data get entity @e[tag=b_plague,limit=1] Health
execute store result bossbar eivar:plague value run scoreboard players get #h tmp
execute if score #h tmp matches ..158 as @e[tag=b_plague,limit=1] unless entity @s[tag=rage] at @s run function eivar:boss/plague/rage
scoreboard players add #plague timer 1
execute if score #plague timer matches 6 at @e[tag=b_plague,limit=1] run particle minecraft:dust{color:[1.0,0.1,0.1],scale:2.0} ~ ~0.2 ~ 2.5 0.1 2.5 0 250 force
execute if score #plague timer matches 6 at @e[tag=b_plague,limit=1] run tellraw @a[distance=..12] ["",{"text":"Берегись удара! Отбеги!","color":"red","italic":false}]
execute if score #plague timer matches 8 at @e[tag=b_plague,limit=1] run function eivar:boss/plague/slam
execute if score #plague timer matches 13 at @e[tag=b_plague,limit=1] run function eivar:boss/plague/adds
execute if score #plague timer matches 14.. run scoreboard players set #plague timer 0
execute unless entity @a[distance=..40] run tp @e[tag=b_plague] ~ -300 ~
execute if score #plague timer matches 3 at @e[tag=b_plague,limit=1] run function eivar:ab/plague_pull
execute if score #plague timer matches 11 at @e[tag=b_plague,limit=1] run function eivar:ab/plague_dash
execute if score #plague timer matches 2 at @e[tag=b_plague,limit=1] run execute at @a[distance=..24] run summon minecraft:marker ~ ~ ~ {Tags:["puddle"]}
execute if score #plague timer matches 7 at @e[tag=b_plague,limit=1] run execute at @a[distance=..24] run summon minecraft:marker ~ ~ ~ {Tags:["puddle"]}
execute if score #plague timer matches 12 at @e[tag=b_plague,limit=1] run execute at @a[distance=..24] run summon minecraft:marker ~ ~ ~ {Tags:["puddle"]}
execute if score #plague timer matches 2 at @e[tag=b_plague,limit=1] run title @a[distance=..30] actionbar {"text":"☠ Ядовитые лужи остаются: не стой в зелёном","color":"red","italic":false,"bold":true}
execute if score #plague timer matches 11 run scoreboard players add #plague cyc 1
execute if score #plague timer matches 12 if score #plague cyc matches 2.. at @e[tag=b_plague,limit=1] run title @a[distance=..30] actionbar {"text":"☠ Сейчас будет Проклятье крови!","color":"dark_red","italic":false,"bold":true}
execute if score #plague timer matches 13 if score #plague cyc matches 2.. at @e[tag=b_plague,limit=1] as @a[distance=..30] run function eivar:curse/on
execute if score #plague timer matches 13 if score #plague cyc matches 2.. run scoreboard players set #plague cyc 0
