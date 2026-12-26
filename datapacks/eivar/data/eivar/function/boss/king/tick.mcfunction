scoreboard players remove #king bcd 1
execute if score #king bcd matches ..0 if entity @a[distance=..16] unless entity @e[tag=b_king] run function eivar:boss/king/spawn
execute if entity @e[tag=b_king] run function eivar:boss/king/live
execute unless entity @e[tag=b_king] run bossbar set eivar:king visible false
execute if score #king bcd matches 1.. if loaded ~ ~ ~ run function eivar:boss/king/timer
execute unless score #king bcd matches 1.. run kill @e[type=text_display,tag=bt_king]
