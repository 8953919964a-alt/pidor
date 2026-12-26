effect clear @e[tag=bspin] levitation
effect give @e[tag=bspin] slow_falling 3 0 true
execute at @e[tag=b_baroness,limit=1] positioned ~2 ~11 ~ run tp @e[tag=bspin,limit=1] ~ ~ ~
scoreboard players set #baroness spinheal 2
execute if entity @e[tag=b_baroness,tag=p2] run scoreboard players set #baroness spincd 6
execute unless entity @e[tag=b_baroness,tag=p2] run scoreboard players set #baroness spincd 12
