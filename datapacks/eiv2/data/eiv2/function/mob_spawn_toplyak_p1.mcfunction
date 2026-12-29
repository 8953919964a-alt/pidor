summon minecraft:husk 1091 70 322 {CustomName:'{"text":"Lv2 Топляк-грузчик","color":"white","bold":false}',CustomNameVisible:1b,Silent:1b,PersistenceRequired:1b,Tags:["e2_tmp","e2_mob","e2_white"],HandItems:[{id:"minecraft:stone_axe",Count:1b},{}],ArmorItems:[{},{},{id:"minecraft:chainmail_chestplate",Count:1b},{}]}
attribute @e[tag=e2_tmp,limit=1] minecraft:minecraft:max_health base set 42
attribute @e[tag=e2_tmp,limit=1] minecraft:minecraft:attack_damage base set 4
attribute @e[tag=e2_tmp,limit=1] minecraft:minecraft:armor base set 1
attribute @e[tag=e2_tmp,limit=1] minecraft:minecraft:movement_speed base set 0.2
attribute @e[tag=e2_tmp,limit=1] minecraft:minecraft:scale base set 1.15
execute store result entity @e[tag=e2_tmp,limit=1] Health double 1 run scoreboard players set #v e2_tmp 42
execute store result score @e[tag=e2_tmp,limit=1] e2_typeid run scoreboard players set #v e2_tmp 2
execute store result score @e[tag=e2_tmp,limit=1] e2_mlvl run scoreboard players set #v e2_tmp 2
tag @e[tag=e2_tmp,limit=1] remove e2_tmp
