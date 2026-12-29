summon minecraft:wither_skeleton ^ ^ ^4 {Tags:["r2b","r2_m","r2_b68","r2_r4"],CustomName:'{"text":"Коралловый Молчащий","color":"red","italic":false,"bold":true}',CustomNameVisible:1b,PersistenceRequired:1b,attributes:[{id:"minecraft:max_health",base:48190.0},{id:"minecraft:attack_damage",base:172.8},{id:"minecraft:movement_speed",base:0.28},{id:"minecraft:follow_range",base:48.0},{id:"minecraft:knockback_resistance",base:1.0},{id:"minecraft:armor",base:8}],Health:48190.0f,HandItems:[{id:"minecraft:diamond_axe",count:1},{}],ArmorItems:[{id:"minecraft:diamond_helmet",count:1},{},{},{}],HandDropChances:[0.0f,0.0f],ArmorDropChances:[0.0f,0.0f,0.0f,0.0f],DeathLootTable:"eivar2:loot/boss4"}
execute at @s run summon minecraft:marker ~ ~ ~ {Tags:["r2bc","r2bc68"]}
scoreboard players set #b68 r2state 1
bossbar set eivar2:b68 players @a
bossbar set eivar2:b68 visible true
bossbar set eivar2:b68 name [{"text":"Коралловый Молчащий","color":"red","bold":true}]
bossbar set eivar2:b68 value 48190
playsound minecraft:entity.wither.spawn hostile @a ~ ~ ~ 1 0.7
tellraw @a ["",{"text":"Коралловый Молчащий пробуждается!","color":"red","bold":true}]
