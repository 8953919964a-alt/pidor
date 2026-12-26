attribute @e[tag=horror_penny,limit=1] minecraft:movement_speed base set 0
execute as @s rotated ~ 0 positioned ^ ^ ^7 run tp @e[tag=horror_penny,limit=1] ~ ~ ~ facing entity @s feet
execute as @s rotated ~ 0 positioned ^ ^ ^12 run summon minecraft:lightning_bolt ~ ~ ~
playsound minecraft:entity.lightning_bolt.thunder player @s ~ ~ ~ 1 1
playsound minecraft:entity.enderman.scream player @s ~ ~ ~ 1.5 0.7
playsound minecraft:entity.phantom.screech player @s ~ ~ ~ 1.2 0.8
effect give @s minecraft:blindness 1 0 true
effect give @s minecraft:nausea 2 0 true
execute at @e[tag=horror_penny,limit=1] run particle minecraft:explosion ~ ~1 ~ 0.4 0.4 0.4 0.1 6
execute at @e[tag=horror_penny,limit=1] run particle minecraft:dust 1 0 0 1 ~ ~1 ~ 0.5 0.5 0.5 0 20
title @s title {"text":"ОН НАШЁЛ ТЕБЯ","color":"red","bold":true}
title @s subtitle {"text":"Он стоит прямо перед тобой. Беги по красным столбикам на восток!","color":"gold"}
tellraw @s {"text":"[10 секунд спустя] Прямо перед тобой стоит ОН. Красный шарик. Белое лицо. Не подходи ближе!","color":"dark_red","bold":true}
schedule function horror:intro/join_gone 80t
