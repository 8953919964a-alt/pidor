attribute @e[tag=horror_penny,limit=1] minecraft:movement_speed base set 0
attribute @e[tag=horror_penny,limit=1] minecraft:scale base set 6
execute as @s rotated ~ 0 positioned ^ ^ ^5 run tp @e[tag=horror_penny,limit=1] ~ ~ ~ facing entity @s feet
execute as @s rotated ~ 0 positioned ^ ^ ^10 run summon minecraft:lightning_bolt ~ ~ ~
title times @s 0 60 10
title @s title {"font":"horror:scream","text":"\ue000"}
title @s subtitle {"text":"ОН ЗДЕСЬ","color":"red","bold":true}
playsound minecraft:entity.enderman.scream player @s ~ ~ ~ 2 0.5
playsound minecraft:entity.phantom.screech player @s ~ ~ ~ 2 0.6
playsound minecraft:entity.ghast.scream player @s ~ ~ ~ 2 0.7
playsound minecraft:entity.warden.sonic_boom player @s ~ ~ ~ 2 1
playsound minecraft:entity.lightning_bolt.thunder player @s ~ ~ ~ 1.5 0.8
effect give @s minecraft:blindness 3 0 true
effect give @s minecraft:darkness 3 0 true
effect give @s minecraft:nausea 3 0 true
effect give @s minecraft:slowness 3 10 true
execute at @e[tag=horror_penny,limit=1] run particle minecraft:explosion ~ ~6 ~ 0.8 2 0.8 0.1 10
schedule function horror:intro/join_gone 60t
