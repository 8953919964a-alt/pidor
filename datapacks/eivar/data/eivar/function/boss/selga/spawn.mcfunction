summon minecraft:stray ~ ~ ~ {Tags:["mob","boss","b_selga","new"],CustomName:'{"text":"☠ Стужная Сельга [19]","color":"red","italic":false}',CustomNameVisible:1b,Health:229f,attributes:[{id:"minecraft:max_health",base:229},{id:"minecraft:attack_damage",base:14.3},{id:"minecraft:scale",base:1.7},{id:"minecraft:follow_range",base:32},{id:"minecraft:knockback_resistance",base:1.0},{id:"minecraft:fall_damage_multiplier",base:0.0}],DeathLootTable:"minecraft:empty",PersistenceRequired:1b,CanPickUpLoot:0b,active_effects:[{id:"minecraft:fire_resistance",duration:-1,show_particles:0b}],HandItems:[{id:"minecraft:bow",count:1},{}],HandDropChances:[0.0f,0.0f],ArmorItems:[{},{id:"minecraft:leather_leggings",count:1,components:{"minecraft:item_model":"eivar:legs4","minecraft:equippable":{slot:"legs",asset_id:"eivar:t4"}}},{id:"minecraft:leather_chestplate",count:1,components:{"minecraft:item_model":"eivar:chest4","minecraft:equippable":{slot:"chest",asset_id:"eivar:t4"}}},{id:"minecraft:leather_helmet",count:1,components:{"minecraft:item_model":"eivar:head4","minecraft:equippable":{slot:"head",asset_id:"eivar:t4"}}}],ArmorDropChances:[0.0f,0.0f,0.0f,0.0f]}
team join foes @e[tag=new]
tag @e[tag=new] remove new
scoreboard players set #selga timer 0
particle minecraft:large_smoke ~ ~1 ~ 1 1 1 0.05 100
playsound minecraft:entity.wither.spawn hostile @a ~ ~ ~ 0.6
tellraw @a[distance=..30] ["",{"text":"☠ Стужная Сельга пробуждается!","color":"dark_red","italic":false}]
scoreboard players set @e[tag=b_selga] mul 5
effect give @e[tag=b_selga] resistance infinite 3 true
execute as @e[tag=b_selga] at @s run function eivar:hp/name
attribute @e[tag=b_selga,limit=1] minecraft:armor base set 12
attribute @e[tag=b_selga,limit=1] minecraft:armor_toughness base set 4
