scoreboard players remove #rena bcd 1
execute if score #rena bcd matches ..0 if entity @a[distance=..16] unless entity @e[tag=b_rena] run function eivar:boss/rena/spawn
execute if entity @e[tag=b_rena] run function eivar:boss/rena/live
execute unless entity @e[tag=b_rena] run bossbar set eivar:rena visible false
execute if score #rena bcd matches 1.. if loaded ~ ~ ~ run function eivar:boss/rena/timer
execute unless score #rena bcd matches 1.. run kill @e[type=text_display,tag=bt_rena]
