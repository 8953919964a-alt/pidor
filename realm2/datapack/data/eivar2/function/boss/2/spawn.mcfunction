summon minecraft:skeleton ^ ^ ^4 {Tags:["r2b","r2_m","r2_b2","r2_r1"],CustomName:'{"text":"Прядильщица Морра","color":"red","italic":false,"bold":true}',CustomNameVisible:1b,PersistenceRequired:1b,attributes:[{id:"minecraft:max_health",base:8672.0},{id:"minecraft:attack_damage",base:47.0},{id:"minecraft:movement_speed",base:0.28},{id:"minecraft:follow_range",base:48.0},{id:"minecraft:knockback_resistance",base:1.0},{id:"minecraft:armor",base:2}],Health:8672.0f,HandItems:[{id:"minecraft:iron_sword",count:1},{}],ArmorItems:[{id:"minecraft:chainmail_helmet",count:1},{},{},{}],HandDropChances:[0.0f,0.0f],ArmorDropChances:[0.0f,0.0f,0.0f,0.0f],DeathLootTable:"eivar2:loot/boss1"}
execute at @s run summon minecraft:marker ~ ~ ~ {Tags:["r2bc","r2bc2"]}
scoreboard players set #b2 r2state 1
bossbar set eivar2:b2 players @a
bossbar set eivar2:b2 visible true
bossbar set eivar2:b2 name [{"text":"Прядильщица Морра","color":"red","bold":true}]
bossbar set eivar2:b2 value 8672
playsound minecraft:entity.wither.spawn hostile @a ~ ~ ~ 1 0.7
tellraw @a ["",{"text":"Прядильщица Морра пробуждается!","color":"red","bold":true}]
