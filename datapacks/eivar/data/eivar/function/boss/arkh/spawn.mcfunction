summon minecraft:wither_skeleton ~ ~ ~ {Tags:["mob","boss","b_arkh","new"],CustomName:'{"text":"☠ Аркх, Голос Бездны [30]","color":"red","italic":false}',CustomNameVisible:1b,Health:634f,attributes:[{id:"minecraft:max_health",base:634},{id:"minecraft:attack_damage",base:26.4},{id:"minecraft:scale",base:2.4},{id:"minecraft:follow_range",base:32},{id:"minecraft:knockback_resistance",base:1.0},{id:"minecraft:fall_damage_multiplier",base:0.0}],DeathLootTable:"minecraft:empty",PersistenceRequired:1b,CanPickUpLoot:0b,active_effects:[{id:"minecraft:fire_resistance",duration:-1,show_particles:0b}],HandItems:[{id:"minecraft:iron_sword",count:1,components:{"minecraft:item_model":"eivar:sword5"}},{}],HandDropChances:[0.0f,0.0f],ArmorItems:[{id:"minecraft:leather_boots",count:1,components:{"minecraft:item_model":"eivar:feet5","minecraft:equippable":{slot:"feet",asset_id:"eivar:t5"}}},{id:"minecraft:leather_leggings",count:1,components:{"minecraft:item_model":"eivar:legs5","minecraft:equippable":{slot:"legs",asset_id:"eivar:t5"}}},{id:"minecraft:leather_chestplate",count:1,components:{"minecraft:item_model":"eivar:chest5","minecraft:equippable":{slot:"chest",asset_id:"eivar:t5"}}},{id:"minecraft:leather_helmet",count:1,components:{"minecraft:item_model":"eivar:head5","minecraft:equippable":{slot:"head",asset_id:"eivar:t5"}}}],ArmorDropChances:[0.0f,0.0f,0.0f,0.0f]}
team join foes @e[tag=new]
tag @e[tag=new] remove new
scoreboard players set #arkh timer 0
particle minecraft:large_smoke ~ ~1 ~ 1 1 1 0.05 100
playsound minecraft:entity.wither.spawn hostile @a ~ ~ ~ 0.6
tellraw @a[distance=..30] ["",{"text":"☠ Аркх, Голос Бездны пробуждается!","color":"dark_red","italic":false}]
scoreboard players set @e[tag=b_arkh] mul 5
effect give @e[tag=b_arkh] resistance infinite 3 true
execute as @e[tag=b_arkh] at @s run function eivar:hp/name
attribute @e[tag=b_arkh,limit=1] minecraft:armor base set 11
attribute @e[tag=b_arkh,limit=1] minecraft:armor_toughness base set 8
