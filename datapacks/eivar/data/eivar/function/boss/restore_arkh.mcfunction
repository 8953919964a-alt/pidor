tag @s remove seal
tag @s remove p2
effect clear @s resistance
effect give @s resistance infinite 3 true
attribute @s minecraft:scale base set 2.4
scoreboard players set #p2 bcd 0
kill @e[tag=seal_add]
