execute as @e[tag=b_bog,limit=1] unless entity @s[x=-155,y=0,z=-60,distance=..30] run tp @s -155 0 -60
bossbar set eivar:bog visible true
bossbar set eivar:bog players @a[distance=..30]
execute store result score #h tmp run data get entity @e[tag=b_bog,limit=1] Health
execute store result bossbar eivar:bog value run scoreboard players get #h tmp
execute if score #h tmp matches ..308 as @e[tag=b_bog,limit=1] unless entity @s[tag=rage] at @s run function eivar:boss/bog/rage
scoreboard players add #bog timer 1
execute if score #bog timer matches 6 at @e[tag=b_bog,limit=1] run particle minecraft:dust{color:[1.0,0.1,0.1],scale:2.0} ~ ~0.2 ~ 2.5 0.1 2.5 0 250 force
execute if score #bog timer matches 6 at @e[tag=b_bog,limit=1] run tellraw @a[distance=..12] ["",{"text":"Берегись удара! Отбеги!","color":"red","italic":false}]
execute if score #bog timer matches 8 at @e[tag=b_bog,limit=1] run function eivar:boss/bog/slam
execute if score #bog timer matches 13 at @e[tag=b_bog,limit=1] run function eivar:boss/bog/adds
execute if score #bog timer matches 14.. run scoreboard players set #bog timer 0
execute unless entity @a[distance=..40] run tp @e[tag=b_bog] ~ -300 ~
execute if score #bog timer matches 3 at @e[tag=b_bog,limit=1] run function eivar:ab/bog_poison
execute if score #bog timer matches 11 at @e[tag=b_bog,limit=1] run function eivar:ab/bog_pull
