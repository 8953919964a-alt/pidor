execute store result score #c tmp if entity @e[tag=sp59]
execute if score #c tmp matches 2.. run return run scoreboard players set #sp59 spt 30
execute if score #sp59 spt matches 1.. run return run scoreboard players remove #sp59 spt 1
execute if score #c tmp matches ..1 unless entity @a[distance=..7] run summon minecraft:ravager ~0 ~ ~-1 {Tags:["mob","m_ch2brute","sp59","new"],CustomName:'{"text":"Страж Врат [38]","color":"white","italic":false}',CustomNameVisible:1b,Health:624f,attributes:[{id:"minecraft:max_health",base:624},{id:"minecraft:attack_damage",base:28.6},{id:"minecraft:scale",base:1.0},{id:"minecraft:follow_range",base:24},{id:"minecraft:knockback_resistance",base:1.0},{id:"minecraft:fall_damage_multiplier",base:0.0}],DeathLootTable:"minecraft:empty",PersistenceRequired:1b,CanPickUpLoot:0b,active_effects:[{id:"minecraft:fire_resistance",duration:-1,show_particles:0b}]}
team join foes @e[tag=new]
tag @e[tag=new] remove new
