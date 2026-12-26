scoreboard players remove #selga bcd 1
execute if score #selga bcd matches ..0 if entity @a[distance=..16] unless entity @e[tag=b_selga] run function eivar:boss/selga/spawn
execute if entity @e[tag=b_selga] run function eivar:boss/selga/live
execute unless entity @e[tag=b_selga] run bossbar set eivar:selga visible false
execute if score #selga bcd matches 1.. if loaded ~ ~ ~ run function eivar:boss/selga/timer
execute unless score #selga bcd matches 1.. run kill @e[type=text_display,tag=bt_selga]
