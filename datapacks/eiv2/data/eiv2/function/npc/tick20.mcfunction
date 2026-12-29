execute unless entity @e[tag=e2_elder,type=minecraft:villager] run function eiv2:npc/spawn_all
execute unless entity @e[tag=e2_npc_hit] run function eiv2:npc/spawn_all
execute unless entity @e[tag=e2_npc_text] run function eiv2:npc/spawn_all
execute as @e[tag=e2_npc] at @s facing entity @a[sort=nearest,limit=1,distance=..14] feet run tp @s ~ ~ ~
