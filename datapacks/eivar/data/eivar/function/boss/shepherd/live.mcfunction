# idle-reset stale boss stats
execute as @e[tag=b_shepherd,limit=1] at @s unless entity @a[distance=..32] run attribute @s minecraft:max_health base set 233
execute as @e[tag=b_shepherd,limit=1] at @s unless entity @a[distance=..32] run attribute @s minecraft:attack_damage base set 15.8
execute as @e[tag=b_shepherd,limit=1] at @s unless entity @a[distance=..32] run attribute @s minecraft:armor base set 0
execute as @e[tag=b_shepherd,limit=1] at @s unless entity @a[distance=..32] run attribute @s minecraft:armor_toughness base set 0
execute as @e[tag=b_shepherd,limit=1] at @s unless entity @a[distance=..32] store result entity @s Health float 1 run attribute @s minecraft:max_health get 1
execute as @e[tag=b_shepherd,limit=1] unless entity @s[x=152,y=0,z=84,distance=..30] run tp @s 152 0 84
execute store result score #by tmp run data get entity @e[tag=b_shepherd,limit=1] Pos[1] 10
execute as @e[tag=b_shepherd,limit=1] if score #by tmp matches ..-100 run attribute @s minecraft:max_health base set 233
execute as @e[tag=b_shepherd,limit=1] if score #by tmp matches ..-100 run attribute @s minecraft:attack_damage base set 15.8
execute as @e[tag=b_shepherd,limit=1] if score #by tmp matches ..-100 store result entity @s Health float 1 run attribute @s minecraft:max_health get 1
bossbar set eivar:shepherd visible true
bossbar set eivar:shepherd players @a[distance=..30]
execute store result score #h tmp run data get entity @e[tag=b_shepherd,limit=1] Health
execute store result bossbar eivar:shepherd value run scoreboard players get #h tmp
execute if score #h tmp matches ..116 as @e[tag=b_shepherd,limit=1] unless entity @s[tag=rage] at @s run function eivar:boss/shepherd/rage
scoreboard players add #shepherd timer 1
execute if score #shepherd timer matches 6 at @e[tag=b_shepherd,limit=1] run particle minecraft:dust{color:[1.0,0.1,0.1],scale:2.0} ~ ~0.2 ~ 2.5 0.1 2.5 0 250 force
execute if score #shepherd timer matches 6 at @e[tag=b_shepherd,limit=1] run tellraw @a[distance=..12] ["",{"text":"Берегись удара! Отбеги!","color":"red","italic":false}]
execute if score #shepherd timer matches 8 at @e[tag=b_shepherd,limit=1] run function eivar:boss/shepherd/slam
execute if score #shepherd timer matches 13 at @e[tag=b_shepherd,limit=1] run function eivar:boss/shepherd/adds
execute if score #shepherd timer matches 14.. run scoreboard players set #shepherd timer 0
execute unless entity @a[distance=..40] run tp @e[tag=b_shepherd] ~ -300 ~
execute if score #shepherd timer matches 3 at @e[tag=b_shepherd,limit=1] run function eivar:ab/shepherd_dark
execute if score #shepherd timer matches 11 at @e[tag=b_shepherd,limit=1] run function eivar:ab/shepherd_meteor
execute if score #shepherd timer matches 11 run scoreboard players add #shepherd cyc 1
execute if score #shepherd timer matches 12 if score #shepherd cyc matches 2.. at @e[tag=b_shepherd,limit=1] run title @a[distance=..30] actionbar {"text":"☠ Сейчас будет Проклятье крови!","color":"dark_red","italic":false,"bold":true}
execute if score #shepherd timer matches 13 if score #shepherd cyc matches 2.. at @e[tag=b_shepherd,limit=1] as @a[distance=..30] run function eivar:curse/on
execute if score #shepherd timer matches 13 if score #shepherd cyc matches 2.. run scoreboard players set #shepherd cyc 0
