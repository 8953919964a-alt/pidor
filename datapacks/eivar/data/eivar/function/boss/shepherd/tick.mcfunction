scoreboard players remove #shepherd bcd 1
execute if score #shepherd bcd matches ..0 if entity @a[distance=..16] unless entity @e[tag=b_shepherd] run function eivar:boss/shepherd/spawn
execute if entity @e[tag=b_shepherd] run function eivar:boss/shepherd/live
execute unless entity @e[tag=b_shepherd] run bossbar set eivar:shepherd visible false
execute if score #shepherd bcd matches 1.. if loaded ~ ~ ~ run function eivar:boss/shepherd/timer
execute unless score #shepherd bcd matches 1.. run kill @e[type=text_display,tag=bt_shepherd]
