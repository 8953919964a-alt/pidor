scoreboard players remove #arkh bcd 1
execute if score #arkh bcd matches ..0 if entity @a[distance=..16] unless entity @e[tag=b_arkh] run function eivar:boss/arkh/spawn
execute if entity @e[tag=b_arkh] run function eivar:boss/arkh/live
execute unless entity @e[tag=b_arkh] run bossbar set eivar:arkh visible false
execute unless entity @e[tag=b_arkh] run kill @e[tag=seal_add]
execute if score #arkh bcd matches 1.. if loaded ~ ~ ~ run function eivar:boss/arkh/timer
execute unless score #arkh bcd matches 1.. run kill @e[type=text_display,tag=bt_arkh]
