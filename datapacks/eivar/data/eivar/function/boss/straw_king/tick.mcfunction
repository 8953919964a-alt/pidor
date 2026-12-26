scoreboard players remove #straw_king bcd 1
execute if score #straw_king bcd matches ..0 if entity @a[distance=..16] unless entity @e[tag=b_straw_king] run function eivar:boss/straw_king/spawn
execute if entity @e[tag=b_straw_king] run function eivar:boss/straw_king/live
execute unless entity @e[tag=b_straw_king] run bossbar set eivar:straw_king visible false
execute if score #straw_king bcd matches 1.. if loaded ~ ~ ~ run function eivar:boss/straw_king/timer
execute unless score #straw_king bcd matches 1.. run kill @e[type=text_display,tag=bt_straw_king]
