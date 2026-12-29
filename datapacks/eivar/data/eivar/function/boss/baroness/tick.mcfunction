scoreboard players remove #baroness bcd 1
execute if score #baroness bcd matches ..0 if entity @a[distance=..16] unless entity @e[tag=b_baroness] run function eivar:boss/baroness/spawn
execute if entity @a[x=-156,y=0,z=-156,distance=..16] if entity @e[tag=b_baroness] run function eivar:boss/baroness/rescuecheck
execute store result score #h tmp run data get entity @e[tag=b_baroness,limit=1] Health
execute store result score #by tmp run data get entity @e[tag=b_baroness,limit=1] Pos[1] 10
execute if entity @a[x=-156,y=0,z=-156,distance=..32] unless score #baroness near matches 1.. if entity @e[tag=b_baroness,tag=!p2] if score #by tmp matches -10.. as @e[tag=b_baroness,limit=1] at @s run tp @s -156 0 -156
execute if entity @a[x=-156,y=0,z=-156,distance=..32] unless score #baroness near matches 1.. if entity @e[tag=b_baroness,tag=!p2] if score #h tmp matches ..1349 as @e[tag=b_baroness,limit=1] at @s run function eivar:boss/baroness/reset
execute if entity @a[x=-156,y=0,z=-156,distance=..32] run scoreboard players set #baroness near 1
execute unless entity @a[x=-156,y=0,z=-156,distance=..32] run scoreboard players set #baroness near 0
execute if entity @e[tag=b_baroness] run function eivar:boss/baroness/live
execute unless entity @e[tag=b_baroness] run bossbar set eivar:baroness visible false
execute unless entity @e[tag=b_baroness] run kill @e[tag=add_baroness]
execute unless entity @e[tag=b_baroness] run tag @e[tag=bspin] remove bspin
execute if score #baroness bcd matches 1.. if loaded ~ ~ ~ run function eivar:boss/baroness/timer
execute unless score #baroness bcd matches 1.. run kill @e[type=text_display,tag=bt_baroness]
execute as @a[x=-156,y=0,z=-176,distance=..2] if entity @s[tag=got_baroness] run function eivar:ch2/gatecheck
execute as @a[x=-156,y=0,z=-176,distance=..2] unless entity @s[tag=got_baroness] run title @s actionbar {"text":"Врата Главы 2 откроются, когда падёт Кровавая Баронесса","color":"red","italic":false}
