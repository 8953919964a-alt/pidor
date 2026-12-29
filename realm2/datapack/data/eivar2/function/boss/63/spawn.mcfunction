summon minecraft:wither_skeleton ^ ^ ^4 {Tags:["r2b","r2_m","r2_b63","r2_r4"],CustomName:'{"text":"Коралловый Владыка Глубин","color":"red","italic":false,"bold":true}',CustomNameVisible:1b,PersistenceRequired:1b,attributes:[{id:"minecraft:max_health",base:41566.0},{id:"minecraft:attack_damage",base:156.9},{id:"minecraft:movement_speed",base:0.28},{id:"minecraft:follow_range",base:48.0},{id:"minecraft:knockback_resistance",base:1.0},{id:"minecraft:armor",base:8}],Health:41566.0f,HandItems:[{id:"minecraft:diamond_axe",count:1},{}],ArmorItems:[{id:"minecraft:diamond_helmet",count:1},{},{},{}],HandDropChances:[0.0f,0.0f],ArmorDropChances:[0.0f,0.0f,0.0f,0.0f],DeathLootTable:"eivar2:loot/boss4"}
execute at @s run summon minecraft:marker ~ ~ ~ {Tags:["r2bc","r2bc63"]}
scoreboard players set #b63 r2state 1
bossbar set eivar2:b63 players @a
bossbar set eivar2:b63 visible true
bossbar set eivar2:b63 name [{"text":"Коралловый Владыка Глубин","color":"red","bold":true}]
bossbar set eivar2:b63 value 41566
playsound minecraft:entity.wither.spawn hostile @a ~ ~ ~ 1 0.7
tellraw @a ["",{"text":"Коралловый Владыка Глубин пробуждается!","color":"red","bold":true}]
