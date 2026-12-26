playsound minecraft:item.crossbow.shoot player @s
execute anchored eyes positioned ^ ^ ^1 run particle minecraft:crit ~ ~ ~ 0.1 0.1 0.1 0 6
execute anchored eyes positioned ^ ^ ^2 run particle minecraft:crit ~ ~ ~ 0.1 0.1 0.1 0 6
execute anchored eyes positioned ^ ^ ^3 run particle minecraft:crit ~ ~ ~ 0.1 0.1 0.1 0 6
execute anchored eyes positioned ^ ^ ^4 run particle minecraft:crit ~ ~ ~ 0.1 0.1 0.1 0 6
execute anchored eyes positioned ^ ^ ^5 run particle minecraft:crit ~ ~ ~ 0.1 0.1 0.1 0 6
execute anchored eyes positioned ^ ^ ^6 run particle minecraft:crit ~ ~ ~ 0.1 0.1 0.1 0 6
execute anchored eyes positioned ^ ^ ^7 run particle minecraft:crit ~ ~ ~ 0.1 0.1 0.1 0 6
execute anchored eyes positioned ^ ^ ^8 run particle minecraft:crit ~ ~ ~ 0.1 0.1 0.1 0 6
execute anchored eyes positioned ^ ^ ^9 run particle minecraft:crit ~ ~ ~ 0.1 0.1 0.1 0 6
execute anchored eyes positioned ^ ^ ^10 run particle minecraft:crit ~ ~ ~ 0.1 0.1 0.1 0 6
execute anchored eyes positioned ^ ^ ^11 run particle minecraft:crit ~ ~ ~ 0.1 0.1 0.1 0 6
execute anchored eyes positioned ^ ^ ^12 run particle minecraft:crit ~ ~ ~ 0.1 0.1 0.1 0 6
execute anchored eyes positioned ^ ^ ^13 run particle minecraft:crit ~ ~ ~ 0.1 0.1 0.1 0 6
execute anchored eyes positioned ^ ^ ^14 run particle minecraft:crit ~ ~ ~ 0.1 0.1 0.1 0 6
execute anchored eyes positioned ^ ^ ^15 run particle minecraft:crit ~ ~ ~ 0.1 0.1 0.1 0 6
execute anchored eyes positioned ^ ^ ^16 run particle minecraft:crit ~ ~ ~ 0.1 0.1 0.1 0 6
execute anchored eyes positioned ^ ^ ^17 run particle minecraft:crit ~ ~ ~ 0.1 0.1 0.1 0 6
execute anchored eyes positioned ^ ^ ^18 run particle minecraft:crit ~ ~ ~ 0.1 0.1 0.1 0 6
execute anchored eyes positioned ^ ^ ^19 run particle minecraft:crit ~ ~ ~ 0.1 0.1 0.1 0 6
execute anchored eyes positioned ^ ^ ^20 run particle minecraft:crit ~ ~ ~ 0.1 0.1 0.1 0 6
execute anchored eyes positioned ^ ^ ^21 run particle minecraft:crit ~ ~ ~ 0.1 0.1 0.1 0 6
execute anchored eyes positioned ^ ^ ^22 run particle minecraft:crit ~ ~ ~ 0.1 0.1 0.1 0 6
execute anchored eyes positioned ^ ^ ^23 run particle minecraft:crit ~ ~ ~ 0.1 0.1 0.1 0 6
execute anchored eyes positioned ^ ^ ^24 run particle minecraft:crit ~ ~ ~ 0.1 0.1 0.1 0 6
execute anchored eyes positioned ^ ^ ^1 run tag @e[tag=mob,distance=..2.4] add pierced
execute anchored eyes positioned ^ ^ ^3 run tag @e[tag=mob,distance=..2.4] add pierced
execute anchored eyes positioned ^ ^ ^5 run tag @e[tag=mob,distance=..2.4] add pierced
execute anchored eyes positioned ^ ^ ^7 run tag @e[tag=mob,distance=..2.4] add pierced
execute anchored eyes positioned ^ ^ ^9 run tag @e[tag=mob,distance=..2.4] add pierced
execute anchored eyes positioned ^ ^ ^11 run tag @e[tag=mob,distance=..2.4] add pierced
execute anchored eyes positioned ^ ^ ^13 run tag @e[tag=mob,distance=..2.4] add pierced
execute anchored eyes positioned ^ ^ ^15 run tag @e[tag=mob,distance=..2.4] add pierced
execute anchored eyes positioned ^ ^ ^17 run tag @e[tag=mob,distance=..2.4] add pierced
execute anchored eyes positioned ^ ^ ^19 run tag @e[tag=mob,distance=..2.4] add pierced
execute anchored eyes positioned ^ ^ ^21 run tag @e[tag=mob,distance=..2.4] add pierced
execute anchored eyes positioned ^ ^ ^23 run tag @e[tag=mob,distance=..2.4] add pierced
execute as @e[tag=pierced] run tag @s add aoe
execute as @e[tag=pierced] run damage @s 42 minecraft:player_attack by @p
tag @e[tag=pierced] remove pierced
