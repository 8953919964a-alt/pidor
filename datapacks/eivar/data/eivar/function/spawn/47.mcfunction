execute store result score #c tmp if entity @e[tag=sp47]
execute if score #c tmp matches 2.. run return run scoreboard players set #sp47 spt 30
execute if score #sp47 spt matches 1.. run return run scoreboard players remove #sp47 spt 1
execute if score #c tmp matches ..1 unless entity @a[distance=..7] run summon minecraft:vindicator ~1 ~ ~2 {Tags:["mob","m_imp","sp47","new"],CustomName:'{"text":"Бес разлома [26]","color":"white","italic":false}',CustomNameVisible:1b,Health:316f,attributes:[{id:"minecraft:max_health",base:316},{id:"minecraft:attack_damage",base:19.8},{id:"minecraft:scale",base:0.85},{id:"minecraft:follow_range",base:20},{id:"minecraft:knockback_resistance",base:1.0},{id:"minecraft:fall_damage_multiplier",base:0.0}],DeathLootTable:"minecraft:empty",PersistenceRequired:1b,CanPickUpLoot:0b,active_effects:[{id:"minecraft:fire_resistance",duration:-1,show_particles:0b}]}
team join foes @e[tag=new]
tag @e[tag=new] remove new
