scoreboard players remove #shaman bcd 1
execute if score #shaman bcd matches ..0 if entity @a[distance=..16] unless entity @e[tag=b_shaman] run function eivar:boss/shaman/spawn
execute if entity @e[tag=b_shaman] run function eivar:boss/shaman/live
execute unless entity @e[tag=b_shaman] run bossbar set eivar:shaman visible false
execute unless entity @e[tag=b_shaman] run kill @e[tag=totem]
execute if score #shaman bcd matches 1.. if loaded ~ ~ ~ run function eivar:boss/shaman/timer
execute unless score #shaman bcd matches 1.. run kill @e[type=text_display,tag=bt_shaman]
