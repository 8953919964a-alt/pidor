execute store result score #c tmp if entity @e[tag=sp33]
execute if score #c tmp matches 2.. run return run scoreboard players set #sp33 spt 30
execute if score #sp33 spt matches 1.. run return run scoreboard players remove #sp33 spt 1
execute if score #c tmp matches ..1 unless entity @a[distance=..7] run summon minecraft:zombie ~-1 ~ ~-1 {Tags:["mob","m_scare","sp33","new","early"],CustomName:'{"text":"Ожившее пугало [4]","color":"white","italic":false}',CustomNameVisible:1b,Health:43f,attributes:[{id:"minecraft:max_health",base:43},{id:"minecraft:attack_damage",base:4.3},{id:"minecraft:scale",base:1.1},{id:"minecraft:follow_range",base:20},{id:"minecraft:knockback_resistance",base:1.0},{id:"minecraft:fall_damage_multiplier",base:0.0}],DeathLootTable:"minecraft:empty",PersistenceRequired:1b,CanPickUpLoot:0b,active_effects:[{id:"minecraft:fire_resistance",duration:-1,show_particles:0b}],IsBaby:0b,HandItems:[{},{}],HandDropChances:[0.0f,0.0f],ArmorItems:[{},{},{},{id:"minecraft:stick",count:1,components:{"minecraft:item_model":"eivar:empty","minecraft:equippable":{slot:"head"}}}],ArmorDropChances:[0.0f,0.0f,0.0f,0.0f]}
team join foes @e[tag=new]
tag @e[tag=new] remove new
