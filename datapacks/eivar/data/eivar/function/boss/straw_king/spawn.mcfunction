summon minecraft:zombie ~ ~ ~ {Tags:["mob","boss","b_straw_king","new"],CustomName:'{"text":"☠ Соломенный Король [6]","color":"red","italic":false}',CustomNameVisible:1b,Health:422f,attributes:[{id:"minecraft:max_health",base:422},{id:"minecraft:attack_damage",base:9.2},{id:"minecraft:scale",base:1.8},{id:"minecraft:follow_range",base:32},{id:"minecraft:knockback_resistance",base:1.0},{id:"minecraft:fall_damage_multiplier",base:0.0}],DeathLootTable:"minecraft:empty",PersistenceRequired:1b,CanPickUpLoot:0b,active_effects:[{id:"minecraft:fire_resistance",duration:-1,show_particles:0b}],IsBaby:0b,HandItems:[{},{}],HandDropChances:[0.0f,0.0f],ArmorItems:[{},{},{id:"minecraft:leather_chestplate",count:1,components:{"minecraft:item_model":"eivar:chest1","minecraft:equippable":{slot:"chest",asset_id:"eivar:t1"}}},{id:"minecraft:leather_helmet",count:1,components:{"minecraft:item_model":"eivar:head1","minecraft:equippable":{slot:"head",asset_id:"eivar:t1"}}}],ArmorDropChances:[0.0f,0.0f,0.0f,0.0f]}
team join foes @e[tag=new]
tag @e[tag=new] remove new
scoreboard players set #straw_king timer 0
particle minecraft:large_smoke ~ ~1 ~ 1 1 1 0.05 100
playsound minecraft:entity.wither.spawn hostile @a ~ ~ ~ 0.6
tellraw @a[distance=..30] ["",{"text":"☠ Соломенный Король пробуждается!","color":"dark_red","italic":false}]
scoreboard players set @e[tag=b_straw_king] mul 1
execute as @e[tag=b_straw_king] at @s run function eivar:hp/name
