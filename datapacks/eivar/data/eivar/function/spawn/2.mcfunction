execute store result score #c tmp if entity @e[tag=sp2]
execute if score #c tmp matches 2.. run return run scoreboard players set #sp2 spt 30
execute if score #sp2 spt matches 1.. run return run scoreboard players remove #sp2 spt 1
execute if score #c tmp matches ..1 unless entity @a[distance=..7] run summon minecraft:hoglin ~-2 ~ ~2 {Tags:["mob","m_boar","sp2","new","early"],CustomName:'{"text":"Дикий кабанчик [1]","color":"white","italic":false}',CustomNameVisible:1b,Health:14f,attributes:[{id:"minecraft:max_health",base:14},{id:"minecraft:attack_damage",base:2.4},{id:"minecraft:scale",base:0.55},{id:"minecraft:follow_range",base:20},{id:"minecraft:knockback_resistance",base:1.0},{id:"minecraft:fall_damage_multiplier",base:0.0}],DeathLootTable:"minecraft:empty",PersistenceRequired:1b,CanPickUpLoot:0b,active_effects:[{id:"minecraft:fire_resistance",duration:-1,show_particles:0b}],IsImmuneToZombification:1b,CannotBeHunted:1b}
team join foes @e[tag=new]
tag @e[tag=new] remove new
