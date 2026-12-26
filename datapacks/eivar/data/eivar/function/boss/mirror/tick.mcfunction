scoreboard players remove #mirror bcd 1
execute if score #mirror bcd matches ..0 if entity @a[distance=..16] unless entity @e[tag=b_mirror] run function eivar:boss/mirror/spawn
execute if entity @e[tag=b_mirror] run function eivar:boss/mirror/live
execute unless entity @e[tag=b_mirror] run bossbar set eivar:mirror visible false
execute if score #mirror bcd matches 1.. if loaded ~ ~ ~ run function eivar:boss/mirror/timer
execute unless score #mirror bcd matches 1.. run kill @e[type=text_display,tag=bt_mirror]
