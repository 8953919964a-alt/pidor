function eivar:boss/baroness/build
summon minecraft:wither_skeleton -156 0 -156 {Tags:["mob","boss","b_baroness","new"],CustomName:'{"text":"☠ Кровавая Баронесса [33]","color":"red","italic":false}',CustomNameVisible:1b,Health:2700f,attributes:[{id:"minecraft:max_health",base:2700},{id:"minecraft:attack_damage",base:43.2},{id:"minecraft:scale",base:2.2},{id:"minecraft:follow_range",base:32},{id:"minecraft:knockback_resistance",base:1.0},{id:"minecraft:fall_damage_multiplier",base:0.0}],DeathLootTable:"minecraft:empty",PersistenceRequired:1b,CanPickUpLoot:0b,active_effects:[{id:"minecraft:fire_resistance",duration:-1,show_particles:0b}],HandItems:[{id:"minecraft:iron_sword",count:1,components:{"minecraft:item_model":"eivar:sword5"}},{}],HandDropChances:[0.0f,0.0f],ArmorItems:[{id:"minecraft:leather_boots",count:1,components:{"minecraft:item_model":"eivar:feet5","minecraft:equippable":{slot:"feet",asset_id:"eivar:t5"}}},{id:"minecraft:leather_leggings",count:1,components:{"minecraft:item_model":"eivar:legs5","minecraft:equippable":{slot:"legs",asset_id:"eivar:t5"}}},{id:"minecraft:leather_chestplate",count:1,components:{"minecraft:item_model":"eivar:chest5","minecraft:equippable":{slot:"chest",asset_id:"eivar:t5"}}},{id:"minecraft:leather_helmet",count:1,components:{"minecraft:item_model":"eivar:head5","minecraft:equippable":{slot:"head",asset_id:"eivar:t5"}}}],ArmorDropChances:[0.0f,0.0f,0.0f,0.0f]}
team join foes @e[tag=new]
tag @e[tag=new] remove new
scoreboard players set #baroness timer 0
particle minecraft:large_smoke -156 1 -156 1 1 1 0.05 100
playsound minecraft:entity.wither.spawn hostile @a ~ ~ ~ 0.6
tellraw @a[distance=..30] ["",{"text":"☠ Кровавая Баронесса пробуждается!","color":"dark_red","italic":false}]
scoreboard players set @e[tag=b_baroness] mul 5
execute as @e[tag=b_baroness] at @s run function eivar:hp/name
scoreboard players set #baroness ccd 10
scoreboard players set #baroness spincd 6
scoreboard players set #baroness spin 0
scoreboard players set #baroness spinheal 0
scoreboard players set #baroness servcd 22
execute as @e[tag=b_baroness] at @s run function eivar:boss/baroness/adds
scoreboard players set #baroness prevh 2700
