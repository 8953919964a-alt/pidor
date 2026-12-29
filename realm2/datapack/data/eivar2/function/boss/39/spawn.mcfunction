summon minecraft:breeze ^ ^ ^4 {Tags:["r2b","r2_m","r2_b39","r2_r3"],CustomName:'{"text":"Громовой Жрец","color":"red","italic":false,"bold":true}',CustomNameVisible:1b,PersistenceRequired:1b,attributes:[{id:"minecraft:max_health",base:21689.0},{id:"minecraft:attack_damage",base:97.0},{id:"minecraft:movement_speed",base:0.28},{id:"minecraft:follow_range",base:48.0},{id:"minecraft:knockback_resistance",base:1.0},{id:"minecraft:armor",base:6}],Health:21689.0f,HandItems:[{id:"minecraft:diamond_sword",count:1},{}],ArmorItems:[{id:"minecraft:iron_chestplate",count:1},{},{},{}],HandDropChances:[0.0f,0.0f],ArmorDropChances:[0.0f,0.0f,0.0f,0.0f],DeathLootTable:"eivar2:loot/boss3"}
execute at @s run summon minecraft:marker ~ ~ ~ {Tags:["r2bc","r2bc39"]}
scoreboard players set #b39 r2state 1
bossbar set eivar2:b39 players @a
bossbar set eivar2:b39 visible true
bossbar set eivar2:b39 name [{"text":"Громовой Жрец","color":"red","bold":true}]
bossbar set eivar2:b39 value 21689
playsound minecraft:entity.wither.spawn hostile @a ~ ~ ~ 1 0.7
tellraw @a ["",{"text":"Громовой Жрец пробуждается!","color":"red","bold":true}]
