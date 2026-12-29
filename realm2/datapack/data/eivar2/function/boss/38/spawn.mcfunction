summon minecraft:vex ^ ^ ^4 {Tags:["r2b","r2_m","r2_b38","r2_r3"],CustomName:'{"text":"Чумной Алхимик","color":"red","italic":false,"bold":true}',CustomNameVisible:1b,PersistenceRequired:1b,attributes:[{id:"minecraft:max_health",base:20834.0},{id:"minecraft:attack_damage",base:94.8},{id:"minecraft:movement_speed",base:0.28},{id:"minecraft:follow_range",base:48.0},{id:"minecraft:knockback_resistance",base:1.0},{id:"minecraft:armor",base:6}],Health:20834.0f,HandItems:[{id:"minecraft:diamond_sword",count:1},{}],ArmorItems:[{id:"minecraft:iron_chestplate",count:1},{},{},{}],HandDropChances:[0.0f,0.0f],ArmorDropChances:[0.0f,0.0f,0.0f,0.0f],DeathLootTable:"eivar2:loot/boss3"}
execute at @s run summon minecraft:marker ~ ~ ~ {Tags:["r2bc","r2bc38"]}
scoreboard players set #b38 r2state 1
bossbar set eivar2:b38 players @a
bossbar set eivar2:b38 visible true
bossbar set eivar2:b38 name [{"text":"Чумной Алхимик","color":"red","bold":true}]
bossbar set eivar2:b38 value 20834
playsound minecraft:entity.wither.spawn hostile @a ~ ~ ~ 1 0.7
tellraw @a ["",{"text":"Чумной Алхимик пробуждается!","color":"red","bold":true}]
