scoreboard players remove #tyrant bcd 1
execute if score #tyrant bcd matches ..0 if entity @a[distance=..16] unless entity @e[tag=b_tyrant] run function eivar:boss/tyrant/spawn
execute if entity @e[tag=b_tyrant] run function eivar:boss/tyrant/live
execute unless entity @e[tag=b_tyrant] run bossbar set eivar:tyrant visible false
execute if score #tyrant bcd matches 1.. if loaded ~ ~ ~ run function eivar:boss/tyrant/timer
execute unless score #tyrant bcd matches 1.. run kill @e[type=text_display,tag=bt_tyrant]
