scoreboard players remove #stone bcd 1
execute if score #stone bcd matches ..0 if entity @a[distance=..16] unless entity @e[tag=b_stone] run function eivar:boss/stone/spawn
execute if entity @e[tag=b_stone] run function eivar:boss/stone/live
execute unless entity @e[tag=b_stone] run bossbar set eivar:stone visible false
execute if score #stone bcd matches 1.. if loaded ~ ~ ~ run function eivar:boss/stone/timer
execute unless score #stone bcd matches 1.. run kill @e[type=text_display,tag=bt_stone]
