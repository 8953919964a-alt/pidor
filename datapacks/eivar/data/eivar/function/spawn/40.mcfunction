execute store result score #c tmp if entity @e[tag=sp40]
execute if score #c tmp matches 2.. run return run scoreboard players set #sp40 spt 30
execute if score #sp40 spt matches 1.. run return run scoreboard players remove #sp40 spt 1
execute if score #c tmp matches ..1 unless entity @a[distance=..7] run summon minecraft:vindicator ~1 ~ ~-1 {Tags:["mob","m_berserk","sp40","new"],CustomName:'{"text":"Лунный берсерк [9]","color":"white","italic":false}',CustomNameVisible:1b,Health:69f,attributes:[{id:"minecraft:max_health",base:69},{id:"minecraft:attack_damage",base:7.7},{id:"minecraft:scale",base:1.15},{id:"minecraft:follow_range",base:20},{id:"minecraft:knockback_resistance",base:1.0},{id:"minecraft:fall_damage_multiplier",base:0.0}],DeathLootTable:"minecraft:empty",PersistenceRequired:1b,CanPickUpLoot:0b,active_effects:[{id:"minecraft:fire_resistance",duration:-1,show_particles:0b}]}
team join foes @e[tag=new]
tag @e[tag=new] remove new
