scoreboard players remove #morra bcd 1
execute if score #morra bcd matches ..0 if entity @a[distance=..16] unless entity @e[tag=b_morra] run function eivar:boss/morra/spawn
execute if entity @e[tag=b_morra] run function eivar:boss/morra/live
execute unless entity @e[tag=b_morra] run bossbar set eivar:morra visible false
execute if score #morra bcd matches 1.. if loaded ~ ~ ~ run function eivar:boss/morra/timer
execute unless score #morra bcd matches 1.. run kill @e[type=text_display,tag=bt_morra]
