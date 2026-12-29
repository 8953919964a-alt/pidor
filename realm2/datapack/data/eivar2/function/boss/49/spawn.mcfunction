summon minecraft:breeze ^ ^ ^4 {Tags:["r2b","r2_m","r2_b49","r2_r3"],CustomName:'{"text":"Ледяной Ревун","color":"red","italic":false,"bold":true}',CustomNameVisible:1b,PersistenceRequired:1b,attributes:[{id:"minecraft:max_health",base:30236.0},{id:"minecraft:attack_damage",base:119.5},{id:"minecraft:movement_speed",base:0.28},{id:"minecraft:follow_range",base:48.0},{id:"minecraft:knockback_resistance",base:1.0},{id:"minecraft:armor",base:6}],Health:30236.0f,HandItems:[{id:"minecraft:diamond_sword",count:1},{}],ArmorItems:[{id:"minecraft:iron_chestplate",count:1},{},{},{}],HandDropChances:[0.0f,0.0f],ArmorDropChances:[0.0f,0.0f,0.0f,0.0f],DeathLootTable:"eivar2:loot/boss3"}
execute at @s run summon minecraft:marker ~ ~ ~ {Tags:["r2bc","r2bc49"]}
scoreboard players set #b49 r2state 1
bossbar set eivar2:b49 players @a
bossbar set eivar2:b49 visible true
bossbar set eivar2:b49 name [{"text":"Ледяной Ревун","color":"red","bold":true}]
bossbar set eivar2:b49 value 30236
playsound minecraft:entity.wither.spawn hostile @a ~ ~ ~ 1 0.7
tellraw @a ["",{"text":"Ледяной Ревун пробуждается!","color":"red","bold":true}]
