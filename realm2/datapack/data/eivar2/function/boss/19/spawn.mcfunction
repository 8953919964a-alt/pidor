summon minecraft:witch ^ ^ ^4 {Tags:["r2b","r2_m","r2_b19","r2_r2"],CustomName:'{"text":"Костяной Пастырь","color":"red","italic":false,"bold":true}',CustomNameVisible:1b,PersistenceRequired:1b,attributes:[{id:"minecraft:max_health",base:12890.0},{id:"minecraft:attack_damage",base:65.2},{id:"minecraft:movement_speed",base:0.28},{id:"minecraft:follow_range",base:48.0},{id:"minecraft:knockback_resistance",base:1.0},{id:"minecraft:armor",base:4}],Health:12890.0f,HandItems:[{id:"minecraft:iron_axe",count:1},{}],ArmorItems:[{id:"minecraft:iron_helmet",count:1},{},{},{}],HandDropChances:[0.0f,0.0f],ArmorDropChances:[0.0f,0.0f,0.0f,0.0f],DeathLootTable:"eivar2:loot/boss2"}
execute at @s run summon minecraft:marker ~ ~ ~ {Tags:["r2bc","r2bc19"]}
scoreboard players set #b19 r2state 1
bossbar set eivar2:b19 players @a
bossbar set eivar2:b19 visible true
bossbar set eivar2:b19 name [{"text":"Костяной Пастырь","color":"red","bold":true}]
bossbar set eivar2:b19 value 12890
playsound minecraft:entity.wither.spawn hostile @a ~ ~ ~ 1 0.7
tellraw @a ["",{"text":"Костяной Пастырь пробуждается!","color":"red","bold":true}]
