# idle-reset stale boss stats
execute as @e[tag=b_mirror,limit=1] at @s unless entity @a[distance=..32] run attribute @s minecraft:max_health base set 845
execute as @e[tag=b_mirror,limit=1] at @s unless entity @a[distance=..32] run attribute @s minecraft:attack_damage base set 11.9
execute as @e[tag=b_mirror,limit=1] at @s unless entity @a[distance=..32] run attribute @s minecraft:armor base set 0
execute as @e[tag=b_mirror,limit=1] at @s unless entity @a[distance=..32] run attribute @s minecraft:armor_toughness base set 0
execute as @e[tag=b_mirror,limit=1] at @s unless entity @a[distance=..32] store result entity @s Health float 1 run attribute @s minecraft:max_health get 1
execute as @e[tag=b_mirror,limit=1] unless entity @s[x=150,y=0,z=145,distance=..30] run tp @s 150 0 145
execute store result score #by tmp run data get entity @e[tag=b_mirror,limit=1] Pos[1] 10
execute as @e[tag=b_mirror,limit=1] if score #by tmp matches ..-100 run attribute @s minecraft:max_health base set 845
execute as @e[tag=b_mirror,limit=1] if score #by tmp matches ..-100 run attribute @s minecraft:attack_damage base set 11.9
execute as @e[tag=b_mirror,limit=1] if score #by tmp matches ..-100 store result entity @s Health float 1 run attribute @s minecraft:max_health get 1
bossbar set eivar:mirror visible true
bossbar set eivar:mirror players @a[distance=..30]
execute store result score #h tmp run data get entity @e[tag=b_mirror,limit=1] Health
execute store result bossbar eivar:mirror value run scoreboard players get #h tmp
execute if score #h tmp matches ..422 as @e[tag=b_mirror,limit=1] unless entity @s[tag=rage] at @s run function eivar:boss/mirror/rage
scoreboard players add #mirror timer 1
execute if score #mirror timer matches 6 at @e[tag=b_mirror,limit=1] run particle minecraft:dust{color:[1.0,0.1,0.1],scale:2.0} ~ ~0.2 ~ 2.5 0.1 2.5 0 250 force
execute if score #mirror timer matches 6 at @e[tag=b_mirror,limit=1] run tellraw @a[distance=..12] ["",{"text":"Берегись удара! Отбеги!","color":"red","italic":false}]
execute if score #mirror timer matches 8 at @e[tag=b_mirror,limit=1] run function eivar:boss/mirror/slam
execute if score #mirror timer matches 13 at @e[tag=b_mirror,limit=1] run function eivar:boss/mirror/adds
execute if score #mirror timer matches 14.. run scoreboard players set #mirror timer 0
execute unless entity @a[distance=..40] run tp @e[tag=b_mirror] ~ -300 ~
execute if score #mirror timer matches 3 at @e[tag=b_mirror,limit=1] run function eivar:ab/mirror_dash
execute if score #mirror timer matches 11 at @e[tag=b_mirror,limit=1] run function eivar:ab/mirror_pull
execute if score #mirror timer matches 6 at @e[tag=b_mirror,limit=1] run title @a[distance=..30] actionbar {"text":"◇ Зеркальный щит! Не бей, урон вернётся тебе","color":"red","italic":false,"bold":true}
execute if score #mirror timer matches 6 run tag @e[tag=b_mirror,limit=1] add mirror
execute if score #mirror timer matches 10 run tag @e[tag=b_mirror,limit=1] remove mirror
execute if score #mirror timer matches 10 at @e[tag=b_mirror,limit=1] run title @a[distance=..30] actionbar {"text":"Щит спал, бей!","color":"red","italic":false,"bold":true}
execute at @e[tag=b_mirror,tag=mirror] run particle minecraft:end_rod ~ ~1.5 ~ 0.6 1 0.6 0.05 40 force
