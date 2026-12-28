# idle-reset stale boss stats
execute as @e[tag=b_thunder,limit=1] at @s unless entity @a[distance=..32] run attribute @s minecraft:max_health base set 464
execute as @e[tag=b_thunder,limit=1] at @s unless entity @a[distance=..32] run attribute @s minecraft:attack_damage base set 19.8
execute as @e[tag=b_thunder,limit=1] at @s unless entity @a[distance=..32] run attribute @s minecraft:armor base set 0
execute as @e[tag=b_thunder,limit=1] at @s unless entity @a[distance=..32] run attribute @s minecraft:armor_toughness base set 0
execute as @e[tag=b_thunder,limit=1] at @s unless entity @a[distance=..32] store result entity @s Health float 1 run attribute @s minecraft:max_health get 1
execute as @e[tag=b_thunder,limit=1] unless entity @s[x=-150,y=0,z=-95,distance=..30] run tp @s -150 0 -95
execute store result score #by tmp run data get entity @e[tag=b_thunder,limit=1] Pos[1] 10
execute as @e[tag=b_thunder,limit=1] if score #by tmp matches ..-100 run attribute @s minecraft:max_health base set 464
execute as @e[tag=b_thunder,limit=1] if score #by tmp matches ..-100 run attribute @s minecraft:attack_damage base set 19.8
execute as @e[tag=b_thunder,limit=1] if score #by tmp matches ..-100 store result entity @s Health float 1 run attribute @s minecraft:max_health get 1
bossbar set eivar:thunder visible true
bossbar set eivar:thunder players @a[distance=..30]
execute store result score #h tmp run data get entity @e[tag=b_thunder,limit=1] Health
execute store result bossbar eivar:thunder value run scoreboard players get #h tmp
execute if score #h tmp matches ..232 as @e[tag=b_thunder,limit=1] unless entity @s[tag=rage] at @s run function eivar:boss/thunder/rage
scoreboard players add #thunder timer 1
execute if score #thunder timer matches 6 at @e[tag=b_thunder,limit=1] run particle minecraft:dust{color:[1.0,0.1,0.1],scale:2.0} ~ ~0.2 ~ 2.5 0.1 2.5 0 250 force
execute if score #thunder timer matches 6 at @e[tag=b_thunder,limit=1] run tellraw @a[distance=..12] ["",{"text":"Берегись удара! Отбеги!","color":"red","italic":false}]
execute if score #thunder timer matches 8 at @e[tag=b_thunder,limit=1] run function eivar:boss/thunder/slam
execute if score #thunder timer matches 13 at @e[tag=b_thunder,limit=1] run function eivar:boss/thunder/adds
execute if score #thunder timer matches 14.. run scoreboard players set #thunder timer 0
execute unless entity @a[distance=..40] run tp @e[tag=b_thunder] ~ -300 ~
execute if score #thunder timer matches 3 at @e[tag=b_thunder,limit=1] run function eivar:ab/thunder_beam
execute if score #thunder timer matches 11 at @e[tag=b_thunder,limit=1] run function eivar:ab/thunder_meteor
execute if score #thunder timer matches 5 at @e[tag=b_thunder,limit=1] run summon minecraft:marker ~5 ~ ~3 {Tags:["safe"]}
execute if score #thunder timer matches 5 at @e[tag=b_thunder,limit=1] run title @a[distance=..30] actionbar {"text":"⚡ Гроза! Беги в зелёный круг","color":"red","italic":false,"bold":true}
execute if score #thunder timer matches 7 at @e[tag=b_thunder,limit=1] run title @a[distance=..30] actionbar {"text":"⚡ 2 секунды! В зелёный круг","color":"red","italic":false,"bold":true}
execute if score #thunder timer matches 9 at @e[tag=b_thunder,limit=1] run function eivar:ab/thunder
