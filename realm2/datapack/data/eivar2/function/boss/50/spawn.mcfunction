summon minecraft:vindicator ^ ^ ^4 {Tags:["r2b","r2_m","r2_b50","r2_r3"],CustomName:'{"text":"Ледяной Архонт","color":"red","italic":false,"bold":true}',CustomNameVisible:1b,PersistenceRequired:1b,attributes:[{id:"minecraft:max_health",base:31091.0},{id:"minecraft:attack_damage",base:121.7},{id:"minecraft:movement_speed",base:0.28},{id:"minecraft:follow_range",base:48.0},{id:"minecraft:knockback_resistance",base:1.0},{id:"minecraft:armor",base:6}],Health:31091.0f,HandItems:[{id:"minecraft:diamond_sword",count:1},{}],ArmorItems:[{id:"minecraft:iron_chestplate",count:1},{},{},{}],HandDropChances:[0.0f,0.0f],ArmorDropChances:[0.0f,0.0f,0.0f,0.0f],DeathLootTable:"eivar2:loot/boss3"}
execute at @s run summon minecraft:marker ~ ~ ~ {Tags:["r2bc","r2bc50"]}
scoreboard players set #b50 r2state 1
bossbar set eivar2:b50 players @a
bossbar set eivar2:b50 visible true
bossbar set eivar2:b50 name [{"text":"Ледяной Архонт","color":"red","bold":true}]
bossbar set eivar2:b50 value 31091
playsound minecraft:entity.wither.spawn hostile @a ~ ~ ~ 1 0.7
tellraw @a ["",{"text":"Ледяной Архонт пробуждается!","color":"red","bold":true}]
