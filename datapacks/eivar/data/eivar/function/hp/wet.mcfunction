scoreboard players operation @s cur = @s mhp
scoreboard players add @s wetc 1
execute unless score @s mul matches 2.. run scoreboard players remove @s cur 1
execute if score @s mul matches 2.. if score @s wetc matches 5.. run scoreboard players remove @s cur 1
execute if score @s wetc matches 5.. run scoreboard players set @s wetc 0
execute if score @s cur matches ..0 run return run damage @s 100000 minecraft:generic_kill by @a[tag=hitter,limit=1]
execute store result entity @s Health float 0.1 run scoreboard players get @s cur
data modify storage eivar:tmp c set value "gray"
data modify storage eivar:tmp d set value 1
data modify storage eivar:tmp off set value 0.0f
execute at @s run function eivar:hp/popup with storage eivar:tmp
execute at @s run function eivar:hp/name
title @a[tag=hitter,limit=1] actionbar {"text":"В воде урон всегда 1","color":"aqua"}
