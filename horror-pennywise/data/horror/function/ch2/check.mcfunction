execute at @e[tag=hdoor,limit=1] if entity @s[distance=..2.5] if data entity @s Inventory[{id:"minecraft:tripwire_hook"}] run function horror:ch3/unlock
