summon minecraft:vindicator ^ ^ ^4 {Tags:["r2b","r2_m","r2_b31","r2_r2"],CustomName:'{"text":"Мшистый Прядильщик","color":"red","italic":false,"bold":true}',CustomNameVisible:1b,PersistenceRequired:1b,attributes:[{id:"minecraft:max_health",base:19507.0},{id:"minecraft:attack_damage",base:84.1},{id:"minecraft:movement_speed",base:0.28},{id:"minecraft:follow_range",base:48.0},{id:"minecraft:knockback_resistance",base:1.0},{id:"minecraft:armor",base:4}],Health:19507.0f,HandItems:[{id:"minecraft:iron_axe",count:1},{}],ArmorItems:[{id:"minecraft:iron_helmet",count:1},{},{},{}],HandDropChances:[0.0f,0.0f],ArmorDropChances:[0.0f,0.0f,0.0f,0.0f],DeathLootTable:"eivar2:loot/boss2"}
execute at @s run summon minecraft:marker ~ ~ ~ {Tags:["r2bc","r2bc31"]}
scoreboard players set #b31 r2state 1
bossbar set eivar2:b31 players @a
bossbar set eivar2:b31 visible true
bossbar set eivar2:b31 name [{"text":"Мшистый Прядильщик","color":"red","bold":true}]
bossbar set eivar2:b31 value 19507
playsound minecraft:entity.wither.spawn hostile @a ~ ~ ~ 1 0.7
tellraw @a ["",{"text":"Мшистый Прядильщик пробуждается!","color":"red","bold":true}]
