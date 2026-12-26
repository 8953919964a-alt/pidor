summon minecraft:zombie ~ ~ ~ {Tags:["mob","boss","b_stone","new"],CustomName:'{"text":"☠ Каменный Дозорный [15]","color":"red","italic":false}',CustomNameVisible:1b,Health:792f,attributes:[{id:"minecraft:max_health",base:792},{id:"minecraft:attack_damage",base:14.3},{id:"minecraft:scale",base:2.3},{id:"minecraft:follow_range",base:32},{id:"minecraft:knockback_resistance",base:1.0},{id:"minecraft:fall_damage_multiplier",base:0.0}],DeathLootTable:"minecraft:empty",PersistenceRequired:1b,CanPickUpLoot:0b,active_effects:[{id:"minecraft:fire_resistance",duration:-1,show_particles:0b}],IsBaby:0b,HandItems:[{},{}],HandDropChances:[0.0f,0.0f],ArmorItems:[{id:"minecraft:leather_boots",count:1,components:{"minecraft:item_model":"eivar:feet3","minecraft:equippable":{slot:"feet",asset_id:"eivar:t3"}}},{id:"minecraft:leather_leggings",count:1,components:{"minecraft:item_model":"eivar:legs3","minecraft:equippable":{slot:"legs",asset_id:"eivar:t3"}}},{id:"minecraft:leather_chestplate",count:1,components:{"minecraft:item_model":"eivar:chest3","minecraft:equippable":{slot:"chest",asset_id:"eivar:t3"}}},{id:"minecraft:leather_helmet",count:1,components:{"minecraft:item_model":"eivar:head3","minecraft:equippable":{slot:"head",asset_id:"eivar:t3"}}}],ArmorDropChances:[0.0f,0.0f,0.0f,0.0f]}
team join foes @e[tag=new]
tag @e[tag=new] remove new
scoreboard players set #stone timer 0
particle minecraft:large_smoke ~ ~1 ~ 1 1 1 0.05 100
playsound minecraft:entity.wither.spawn hostile @a ~ ~ ~ 0.6
tellraw @a[distance=..30] ["",{"text":"☠ Каменный Дозорный пробуждается!","color":"dark_red","italic":false}]
scoreboard players set @e[tag=b_stone] mul 1
execute as @e[tag=b_stone] at @s run function eivar:hp/name
