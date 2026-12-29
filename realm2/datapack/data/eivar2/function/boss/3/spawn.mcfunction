summon minecraft:zombie ^ ^ ^4 {Tags:["r2b","r2_m","r2_b3","r2_r1"],CustomName:'{"text":"Стужная Сельга","color":"red","italic":false,"bold":true}',CustomNameVisible:1b,PersistenceRequired:1b,attributes:[{id:"minecraft:max_health",base:9028.0},{id:"minecraft:attack_damage",base:48.1},{id:"minecraft:movement_speed",base:0.28},{id:"minecraft:follow_range",base:48.0},{id:"minecraft:knockback_resistance",base:1.0},{id:"minecraft:armor",base:2}],Health:9028.0f,HandItems:[{id:"minecraft:iron_sword",count:1},{}],ArmorItems:[{id:"minecraft:chainmail_helmet",count:1},{},{},{}],HandDropChances:[0.0f,0.0f],ArmorDropChances:[0.0f,0.0f,0.0f,0.0f],DeathLootTable:"eivar2:loot/boss1"}
execute at @s run summon minecraft:marker ~ ~ ~ {Tags:["r2bc","r2bc3"]}
scoreboard players set #b3 r2state 1
bossbar set eivar2:b3 players @a
bossbar set eivar2:b3 visible true
bossbar set eivar2:b3 name [{"text":"Стужная Сельга","color":"red","bold":true}]
bossbar set eivar2:b3 value 9028
playsound minecraft:entity.wither.spawn hostile @a ~ ~ ~ 1 0.7
tellraw @a ["",{"text":"Стужная Сельга пробуждается!","color":"red","bold":true}]
