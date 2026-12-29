summon minecraft:skeleton ^ ^ ^4 {Tags:["r2b","r2_m","r2_b7","r2_r1"],CustomName:'{"text":"Пепельный Хранитель Пепла","color":"red","italic":false,"bold":true}',CustomNameVisible:1b,PersistenceRequired:1b,attributes:[{id:"minecraft:max_health",base:10451.0},{id:"minecraft:attack_damage",base:52.6},{id:"minecraft:movement_speed",base:0.28},{id:"minecraft:follow_range",base:48.0},{id:"minecraft:knockback_resistance",base:1.0},{id:"minecraft:armor",base:2}],Health:10451.0f,HandItems:[{id:"minecraft:iron_sword",count:1},{}],ArmorItems:[{id:"minecraft:chainmail_helmet",count:1},{},{},{}],HandDropChances:[0.0f,0.0f],ArmorDropChances:[0.0f,0.0f,0.0f,0.0f],DeathLootTable:"eivar2:loot/boss1"}
execute at @s run summon minecraft:marker ~ ~ ~ {Tags:["r2bc","r2bc7"]}
scoreboard players set #b7 r2state 1
bossbar set eivar2:b7 players @a
bossbar set eivar2:b7 visible true
bossbar set eivar2:b7 name [{"text":"Пепельный Хранитель Пепла","color":"red","bold":true}]
bossbar set eivar2:b7 value 10451
playsound minecraft:entity.wither.spawn hostile @a ~ ~ ~ 1 0.7
tellraw @a ["",{"text":"Пепельный Хранитель Пепла пробуждается!","color":"red","bold":true}]
