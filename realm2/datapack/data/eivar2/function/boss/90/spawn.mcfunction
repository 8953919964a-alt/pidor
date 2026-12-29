summon minecraft:hoglin ^ ^ ^4 {Tags:["r2b","r2_m","r2_b90","r2_r5"],CustomName:'{"text":"Пустотный Последний Владыка","color":"red","italic":false,"bold":true}',CustomNameVisible:1b,PersistenceRequired:1b,attributes:[{id:"minecraft:max_health",base:82909.0},{id:"minecraft:attack_damage",base:263.5},{id:"minecraft:movement_speed",base:0.28},{id:"minecraft:follow_range",base:48.0},{id:"minecraft:knockback_resistance",base:1.0},{id:"minecraft:armor",base:10}],Health:82909.0f,HandItems:[{id:"minecraft:netherite_sword",count:1},{}],ArmorItems:[{id:"minecraft:netherite_helmet",count:1},{},{},{}],HandDropChances:[0.0f,0.0f],ArmorDropChances:[0.0f,0.0f,0.0f,0.0f],DeathLootTable:"eivar2:loot/boss5"}
execute at @s run summon minecraft:marker ~ ~ ~ {Tags:["r2bc","r2bc90"]}
scoreboard players set #b90 r2state 1
bossbar set eivar2:b90 players @a
bossbar set eivar2:b90 visible true
bossbar set eivar2:b90 name [{"text":"Пустотный Последний Владыка","color":"red","bold":true}]
bossbar set eivar2:b90 value 82909
playsound minecraft:entity.wither.spawn hostile @a ~ ~ ~ 1 0.7
tellraw @a ["",{"text":"Пустотный Последний Владыка пробуждается!","color":"red","bold":true}]
