summon minecraft:vindicator ^ ^ ^4 {Tags:["r2b","r2_m","r2_b40","r2_r3"],CustomName:'{"text":"Королевский Палач","color":"red","italic":false,"bold":true}',CustomNameVisible:1b,PersistenceRequired:1b,attributes:[{id:"minecraft:max_health",base:22543.0},{id:"minecraft:attack_damage",base:99.3},{id:"minecraft:movement_speed",base:0.28},{id:"minecraft:follow_range",base:48.0},{id:"minecraft:knockback_resistance",base:1.0},{id:"minecraft:armor",base:6}],Health:22543.0f,HandItems:[{id:"minecraft:diamond_sword",count:1},{}],ArmorItems:[{id:"minecraft:iron_chestplate",count:1},{},{},{}],HandDropChances:[0.0f,0.0f],ArmorDropChances:[0.0f,0.0f,0.0f,0.0f],DeathLootTable:"eivar2:loot/boss3"}
execute at @s run summon minecraft:marker ~ ~ ~ {Tags:["r2bc","r2bc40"]}
scoreboard players set #b40 r2state 1
bossbar set eivar2:b40 players @a
bossbar set eivar2:b40 visible true
bossbar set eivar2:b40 name [{"text":"Королевский Палач","color":"red","bold":true}]
bossbar set eivar2:b40 value 22543
playsound minecraft:entity.wither.spawn hostile @a ~ ~ ~ 1 0.7
tellraw @a ["",{"text":"Королевский Палач пробуждается!","color":"red","bold":true}]
