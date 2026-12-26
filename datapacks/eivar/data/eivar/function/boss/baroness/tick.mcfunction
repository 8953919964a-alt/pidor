scoreboard players remove #baroness bcd 1
execute if score #baroness bcd matches ..0 if entity @a[distance=..16] unless entity @e[tag=b_baroness] run function eivar:boss/baroness/spawn
execute if entity @e[tag=b_baroness] run function eivar:boss/baroness/live
execute unless entity @e[tag=b_baroness] run bossbar set eivar:baroness visible false
execute unless entity @e[tag=b_baroness] run kill @e[tag=add_baroness]
execute unless entity @e[tag=b_baroness] run tag @e[tag=bspin] remove bspin
execute if score #baroness bcd matches 1.. if loaded ~ ~ ~ run function eivar:boss/baroness/timer
execute unless score #baroness bcd matches 1.. run kill @e[type=text_display,tag=bt_baroness]
