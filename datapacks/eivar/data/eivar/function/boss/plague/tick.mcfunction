scoreboard players remove #plague bcd 1
execute if score #plague bcd matches ..0 if entity @a[distance=..16] unless entity @e[tag=b_plague] run function eivar:boss/plague/spawn
execute if entity @e[tag=b_plague] run function eivar:boss/plague/live
execute unless entity @e[tag=b_plague] run bossbar set eivar:plague visible false
execute if score #plague bcd matches 1.. if loaded ~ ~ ~ run function eivar:boss/plague/timer
execute unless score #plague bcd matches 1.. run kill @e[type=text_display,tag=bt_plague]
