execute if entity @e[tag=bspin] at @e[tag=b_baroness,limit=1] positioned ~ ~10 ~ run tp @e[tag=bspin,limit=1] ~ ~ ~
effect give @e[tag=bspin,limit=1] levitation 1 0 true
execute as @e[tag=b_baroness,limit=1] run tp @s ~ ~ ~ ~90 ~
execute at @e[tag=b_baroness,limit=1] run particle minecraft:dust{color:[0.9,0.1,0.1],scale:1.5} ~ ~3 ~ 2 2 2 0.3 40 force
scoreboard players remove #baroness spin 1
execute if score #baroness spin matches 0 run function eivar:boss/baroness/spin_end
execute unless entity @e[tag=bspin] run scoreboard players set #baroness spin 0
