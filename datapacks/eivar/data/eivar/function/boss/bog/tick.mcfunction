scoreboard players remove #bog bcd 1
execute if score #bog bcd matches ..0 if entity @a[distance=..16] unless entity @e[tag=b_bog] run function eivar:boss/bog/spawn
execute if entity @e[tag=b_bog] run function eivar:boss/bog/live
execute unless entity @e[tag=b_bog] run bossbar set eivar:bog visible false
execute if score #bog bcd matches 1.. if loaded ~ ~ ~ run function eivar:boss/bog/timer
execute unless score #bog bcd matches 1.. run kill @e[type=text_display,tag=bt_bog]
