execute store result score #c tmp if entity @e[tag=sp17]
execute if score #c tmp matches 2.. run return run scoreboard players set #sp17 spt 30
execute if score #sp17 spt matches 1.. run return run scoreboard players remove #sp17 spt 1
execute if score #c tmp matches ..1 unless entity @a[distance=..7] run summon minecraft:silverfish ~-1 ~ ~0 {Tags:["mob","m_golemling","sp17","new"],CustomName:'{"text":"Каменный осколыш [13]","color":"white","italic":false}',CustomNameVisible:1b,Health:66f,attributes:[{id:"minecraft:max_health",base:66},{id:"minecraft:attack_damage",base:7.9},{id:"minecraft:scale",base:2.4},{id:"minecraft:follow_range",base:20},{id:"minecraft:knockback_resistance",base:1.0},{id:"minecraft:fall_damage_multiplier",base:0.0}],DeathLootTable:"minecraft:empty",PersistenceRequired:1b,CanPickUpLoot:0b,active_effects:[{id:"minecraft:fire_resistance",duration:-1,show_particles:0b}]}
team join foes @e[tag=new]
tag @e[tag=new] remove new
