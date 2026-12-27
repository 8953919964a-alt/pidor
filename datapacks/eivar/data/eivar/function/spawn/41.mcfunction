execute store result score #c tmp if entity @e[tag=sp41]
execute if score #c tmp matches 2.. run return run scoreboard players set #sp41 spt 30
execute if score #sp41 spt matches 1.. run return run scoreboard players remove #sp41 spt 1
execute if score #c tmp matches ..1 unless entity @a[distance=..7] run summon minecraft:vindicator ~0 ~ ~-1 {Tags:["mob","m_berserk","sp41","new"],CustomName:'{"text":"Лунный берсерк [9]","color":"white","italic":false}',CustomNameVisible:1b,Health:83f,attributes:[{id:"minecraft:max_health",base:83},{id:"minecraft:attack_damage",base:9.2},{id:"minecraft:scale",base:1.15},{id:"minecraft:follow_range",base:20},{id:"minecraft:knockback_resistance",base:1.0},{id:"minecraft:fall_damage_multiplier",base:0.0}],DeathLootTable:"minecraft:empty",PersistenceRequired:1b,CanPickUpLoot:0b,active_effects:[{id:"minecraft:fire_resistance",duration:-1,show_particles:0b}]}
team join foes @e[tag=new]
tag @e[tag=new] remove new
