summon minecraft:vindicator ~ ~ ~ {Tags:["mob","boss","b_rook","new"],CustomName:'{"text":"☠ Атаман Грач [5]","color":"red","italic":false}',CustomNameVisible:1b,Health:317f,attributes:[{id:"minecraft:max_health",base:317},{id:"minecraft:attack_damage",base:7.9},{id:"minecraft:scale",base:1.4},{id:"minecraft:follow_range",base:32},{id:"minecraft:knockback_resistance",base:1.0},{id:"minecraft:fall_damage_multiplier",base:0.0}],DeathLootTable:"minecraft:empty",PersistenceRequired:1b,CanPickUpLoot:0b,active_effects:[{id:"minecraft:fire_resistance",duration:-1,show_particles:0b}],HandItems:[{id:"minecraft:iron_sword",count:1,components:{"minecraft:item_model":"eivar:sword4"}},{}],HandDropChances:[0.0f,0.0f],ArmorItems:[{},{id:"minecraft:leather_leggings",count:1,components:{"minecraft:item_model":"eivar:legs2","minecraft:equippable":{slot:"legs",asset_id:"eivar:t2"}}},{id:"minecraft:leather_chestplate",count:1,components:{"minecraft:item_model":"eivar:chest2","minecraft:equippable":{slot:"chest",asset_id:"eivar:t2"}}},{}],ArmorDropChances:[0.0f,0.0f,0.0f,0.0f]}
team join foes @e[tag=new]
tag @e[tag=new] remove new
scoreboard players set #rook timer 0
particle minecraft:large_smoke ~ ~1 ~ 1 1 1 0.05 100
playsound minecraft:entity.wither.spawn hostile @a ~ ~ ~ 0.6
tellraw @a[distance=..30] ["",{"text":"☠ Атаман Грач пробуждается!","color":"dark_red","italic":false}]
scoreboard players set @e[tag=b_rook] mul 1
execute as @e[tag=b_rook] at @s run function eivar:hp/name
