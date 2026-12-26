scoreboard players remove #thunder bcd 1
execute if score #thunder bcd matches ..0 if entity @a[distance=..16] unless entity @e[tag=b_thunder] run function eivar:boss/thunder/spawn
execute if entity @e[tag=b_thunder] run function eivar:boss/thunder/live
execute unless entity @e[tag=b_thunder] run bossbar set eivar:thunder visible false
execute unless entity @e[tag=b_thunder] run kill @e[type=marker,tag=safe]
execute if score #thunder bcd matches 1.. if loaded ~ ~ ~ run function eivar:boss/thunder/timer
execute unless score #thunder bcd matches 1.. run kill @e[type=text_display,tag=bt_thunder]
