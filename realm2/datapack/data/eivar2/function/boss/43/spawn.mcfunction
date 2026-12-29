summon minecraft:vex ^ ^ ^4 {Tags:["r2b","r2_m","r2_b43","r2_r3"],CustomName:'{"text":"Кристальный Ревун","color":"red","italic":false,"bold":true}',CustomNameVisible:1b,PersistenceRequired:1b,attributes:[{id:"minecraft:max_health",base:25108.0},{id:"minecraft:attack_damage",base:106.0},{id:"minecraft:movement_speed",base:0.28},{id:"minecraft:follow_range",base:48.0},{id:"minecraft:knockback_resistance",base:1.0},{id:"minecraft:armor",base:6}],Health:25108.0f,HandItems:[{id:"minecraft:diamond_sword",count:1},{}],ArmorItems:[{id:"minecraft:iron_chestplate",count:1},{},{},{}],HandDropChances:[0.0f,0.0f],ArmorDropChances:[0.0f,0.0f,0.0f,0.0f],DeathLootTable:"eivar2:loot/boss3"}
execute at @s run summon minecraft:marker ~ ~ ~ {Tags:["r2bc","r2bc43"]}
scoreboard players set #b43 r2state 1
bossbar set eivar2:b43 players @a
bossbar set eivar2:b43 visible true
bossbar set eivar2:b43 name [{"text":"Кристальный Ревун","color":"red","bold":true}]
bossbar set eivar2:b43 value 25108
playsound minecraft:entity.wither.spawn hostile @a ~ ~ ~ 1 0.7
tellraw @a ["",{"text":"Кристальный Ревун пробуждается!","color":"red","bold":true}]
