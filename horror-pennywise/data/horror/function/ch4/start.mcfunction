scoreboard players set #chapter horror_var 4
scoreboard players set @a horror_prog 3
execute at @e[tag=hcircus,limit=1] run tp @a ~ ~1 ~
execute at @e[tag=hcircus,limit=1] run spawnpoint @a ~ ~ ~
title @s title {"text":"🎪 БЕГИ К ВЫХОДУ!","color":"dark_red","bold":true}
title @s subtitle {"text":"Ворота на востоке. Он идёт за тобой. БЕГИ!","color":"red"}
tellraw @a {"text":"Сверху, из тьмы канализации, слышен смех. Ворота цирка — на востоке. Не останавливайся!","color":"red","bold":true}
playsound minecraft:entity.witch.ambient player @s ~ ~ ~ 2 0.7
playsound minecraft:entity.enderman.scream player @a ~ ~ ~ 1.5 0.7
execute as @a[limit=1] facing entity @s feet positioned ^ ^ ^3 run tp @e[tag=horror_penny,limit=1] ~ ~ ~
scoreboard players set #mstate horror_var 4
attribute @e[tag=horror_penny,limit=1] minecraft:movement_speed base set 0.34
experience add @s 3 levels
