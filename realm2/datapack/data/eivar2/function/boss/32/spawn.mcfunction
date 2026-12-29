summon minecraft:pillager ^ ^ ^4 {Tags:["r2b","r2_m","r2_b32","r2_r2"],CustomName:'{"text":"Мшистый Мать Стаи","color":"red","italic":false,"bold":true}',CustomNameVisible:1b,PersistenceRequired:1b,attributes:[{id:"minecraft:max_health",base:20058.0},{id:"minecraft:attack_damage",base:85.7},{id:"minecraft:movement_speed",base:0.28},{id:"minecraft:follow_range",base:48.0},{id:"minecraft:knockback_resistance",base:1.0},{id:"minecraft:armor",base:4}],Health:20058.0f,HandItems:[{id:"minecraft:iron_axe",count:1},{}],ArmorItems:[{id:"minecraft:iron_helmet",count:1},{},{},{}],HandDropChances:[0.0f,0.0f],ArmorDropChances:[0.0f,0.0f,0.0f,0.0f],DeathLootTable:"eivar2:loot/boss2"}
execute at @s run summon minecraft:marker ~ ~ ~ {Tags:["r2bc","r2bc32"]}
scoreboard players set #b32 r2state 1
bossbar set eivar2:b32 players @a
bossbar set eivar2:b32 visible true
bossbar set eivar2:b32 name [{"text":"Мшистый Мать Стаи","color":"red","bold":true}]
bossbar set eivar2:b32 value 20058
playsound minecraft:entity.wither.spawn hostile @a ~ ~ ~ 1 0.7
tellraw @a ["",{"text":"Мшистый Мать Стаи пробуждается!","color":"red","bold":true}]
