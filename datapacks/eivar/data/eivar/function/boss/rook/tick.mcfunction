scoreboard players remove #rook bcd 1
execute if score #rook bcd matches ..0 if entity @a[distance=..16] unless entity @e[tag=b_rook] run function eivar:boss/rook/spawn
execute if entity @e[tag=b_rook] run function eivar:boss/rook/live
execute unless entity @e[tag=b_rook] run bossbar set eivar:rook visible false
execute if score #rook bcd matches 1.. if loaded ~ ~ ~ run function eivar:boss/rook/timer
execute unless score #rook bcd matches 1.. run kill @e[type=text_display,tag=bt_rook]
