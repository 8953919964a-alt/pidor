summon minecraft:witch ~ ~ ~ {Tags:["mob","boss","b_shaman","new"],CustomName:'{"text":"☠ Шаман Костров [13]","color":"red","italic":false}',CustomNameVisible:1b,Health:211f,attributes:[{id:"minecraft:max_health",base:211},{id:"minecraft:attack_damage",base:13.2},{id:"minecraft:scale",base:1.6},{id:"minecraft:follow_range",base:32},{id:"minecraft:knockback_resistance",base:1.0},{id:"minecraft:fall_damage_multiplier",base:0.0}],DeathLootTable:"minecraft:empty",PersistenceRequired:1b,CanPickUpLoot:0b,active_effects:[{id:"minecraft:fire_resistance",duration:-1,show_particles:0b}]}
team join foes @e[tag=new]
tag @e[tag=new] remove new
scoreboard players set #shaman timer 0
particle minecraft:large_smoke ~ ~1 ~ 1 1 1 0.05 100
playsound minecraft:entity.wither.spawn hostile @a ~ ~ ~ 0.6
tellraw @a[distance=..30] ["",{"text":"☠ Шаман Костров пробуждается!","color":"dark_red","italic":false}]
scoreboard players set @e[tag=b_shaman] mul 5
effect give @e[tag=b_shaman] resistance infinite 3 true
execute as @e[tag=b_shaman] at @s run function eivar:hp/name
