effect clear @a[limit=1] minecraft:blindness
effect clear @a[limit=1] minecraft:darkness
effect clear @a[limit=1] minecraft:nausea
effect clear @a[limit=1] minecraft:slowness
attribute @e[tag=horror_penny,limit=1] minecraft:scale base set 1
execute at @e[tag=horror_penny,limit=1] run particle minecraft:poof ~ ~3 ~ 1.2 1.2 1.2 0.2 40
playsound minecraft:entity.firework_rocket.blast player @a ~ ~ ~ 1 1.2
attribute @e[tag=horror_penny,limit=1] minecraft:movement_speed base set 0.25
execute at @e[tag=hden1,limit=1] run tp @e[tag=horror_penny,limit=1] ~ ~1 ~
title times @a 10 70 20
title @a title {"text":"БЕГИ НА ВОСТОК!","color":"red","bold":true}
tellraw @a {"text":"ХЛОПОК! Шарик лопнул — и он исчез. Иди на восток по красным столбикам. Сейчас.","color":"red","bold":true}
scoreboard players set #mstate horror_var 1
scoreboard players set #mtimer horror_var 100
