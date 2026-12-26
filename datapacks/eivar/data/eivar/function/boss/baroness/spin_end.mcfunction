effect clear @e[tag=bspin] levitation
execute at @e[tag=b_baroness,limit=1] positioned ~2 ~11 ~ run tp @e[tag=bspin,limit=1] ~ ~ ~
execute as @e[tag=b_baroness,limit=1] unless entity @s[tag=seal] run function eivar:boss/baroness/vamp_spin
scoreboard players set #baroness spinheal 2
execute if entity @e[tag=b_baroness,tag=p2] run scoreboard players set #baroness spincd 8
execute unless entity @e[tag=b_baroness,tag=p2] run scoreboard players set #baroness spincd 16
