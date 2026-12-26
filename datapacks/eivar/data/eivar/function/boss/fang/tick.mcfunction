scoreboard players remove #fang bcd 1
execute if score #fang bcd matches ..0 if entity @a[distance=..16] unless entity @e[tag=b_fang] run function eivar:boss/fang/spawn
execute if entity @e[tag=b_fang] run function eivar:boss/fang/live
execute unless entity @e[tag=b_fang] run bossbar set eivar:fang visible false
execute if score #fang bcd matches 1.. if loaded ~ ~ ~ run function eivar:boss/fang/timer
execute unless score #fang bcd matches 1.. run kill @e[type=text_display,tag=bt_fang]
