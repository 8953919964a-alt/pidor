execute store result score #c tmp if entity @e[tag=sp10]
execute if score #c tmp matches 2.. run return run scoreboard players set #sp10 spt 30
execute if score #sp10 spt matches 1.. run return run scoreboard players remove #sp10 spt 1
execute if score #c tmp matches ..1 unless entity @a[distance=..7] run summon minecraft:cave_spider ~1 ~ ~-2 {Tags:["mob","m_venom","sp10","new","early"],CustomName:'{"text":"Ядовитый ткач [7]","color":"white","italic":false}',CustomNameVisible:1b,Health:34f,attributes:[{id:"minecraft:max_health",base:34},{id:"minecraft:attack_damage",base:4.8},{id:"minecraft:scale",base:1.3},{id:"minecraft:follow_range",base:20},{id:"minecraft:knockback_resistance",base:1.0},{id:"minecraft:fall_damage_multiplier",base:0.0}],DeathLootTable:"minecraft:empty",PersistenceRequired:1b,CanPickUpLoot:0b,active_effects:[{id:"minecraft:fire_resistance",duration:-1,show_particles:0b}]}
team join foes @e[tag=new]
tag @e[tag=new] remove new
