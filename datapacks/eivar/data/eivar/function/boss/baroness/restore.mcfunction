tag @s remove seal
tag @s remove p2
tag @s remove healed30
tag @s remove rage
effect clear @s resistance
effect clear @s speed
attribute @s minecraft:attack_damage base set 30.0
attribute @s minecraft:movement_speed modifier remove eivar:baroness_p2
attribute @s minecraft:movement_speed modifier remove eivar:baroness_rage
kill @e[tag=add_baroness]
effect clear @e[tag=bspin] levitation
tag @e[tag=bspin] remove bspin
scoreboard players set #baroness timer 0
scoreboard players set #baroness ccd 10
scoreboard players set #baroness spincd 6
scoreboard players set #baroness spin 0
scoreboard players set #baroness spinheal 0
scoreboard players set #baroness servcd 40
