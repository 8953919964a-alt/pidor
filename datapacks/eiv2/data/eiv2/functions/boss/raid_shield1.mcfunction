scoreboard players set #shstage e2_state 1
scoreboard players set #shield_up e2_state 1
effect give @s minecraft:resistance 999999 5 true
tellraw @a[distance=..40] [{"text":"🛡 Архаэль прячется за щитом! Убей его капитанов!","color":"light_purple","bold":true}]
summon minecraft:zombie_villager ~ ~ ~ {Tags:["e2_tmp","e2_mob","e2_raid_add","e2_elite"],PersistenceRequired:1b,Silent:1b}
attribute @e[tag=e2_tmp,limit=1] minecraft:generic.max_health base set 240
attribute @e[tag=e2_tmp,limit=1] minecraft:generic.attack_damage base set 8
attribute @e[tag=e2_tmp,limit=1] minecraft:generic.armor base set 5
attribute @e[tag=e2_tmp,limit=1] minecraft:generic.movement_speed base set 0.25
attribute @e[tag=e2_tmp,limit=1] minecraft:generic.scale base set 1.2
execute store result entity @e[tag=e2_tmp,limit=1] Health double 1 run scoreboard players set #v e2_tmp 240
execute store result score @e[tag=e2_tmp,limit=1] e2_typeid run scoreboard players set #v e2_tmp 10
execute store result score @e[tag=e2_tmp,limit=1] e2_mlvl run scoreboard players set #v e2_tmp 6
tag @e[tag=e2_tmp,limit=1] remove e2_tmp
summon minecraft:zombie_villager ~ ~ ~ {Tags:["e2_tmp","e2_mob","e2_raid_add","e2_elite"],PersistenceRequired:1b,Silent:1b}
attribute @e[tag=e2_tmp,limit=1] minecraft:generic.max_health base set 240
attribute @e[tag=e2_tmp,limit=1] minecraft:generic.attack_damage base set 8
attribute @e[tag=e2_tmp,limit=1] minecraft:generic.armor base set 5
attribute @e[tag=e2_tmp,limit=1] minecraft:generic.movement_speed base set 0.25
attribute @e[tag=e2_tmp,limit=1] minecraft:generic.scale base set 1.2
execute store result entity @e[tag=e2_tmp,limit=1] Health double 1 run scoreboard players set #v e2_tmp 240
execute store result score @e[tag=e2_tmp,limit=1] e2_typeid run scoreboard players set #v e2_tmp 10
execute store result score @e[tag=e2_tmp,limit=1] e2_mlvl run scoreboard players set #v e2_tmp 6
tag @e[tag=e2_tmp,limit=1] remove e2_tmp
summon minecraft:zombie_villager ~ ~ ~ {Tags:["e2_tmp","e2_mob","e2_raid_add","e2_elite"],PersistenceRequired:1b,Silent:1b}
attribute @e[tag=e2_tmp,limit=1] minecraft:generic.max_health base set 240
attribute @e[tag=e2_tmp,limit=1] minecraft:generic.attack_damage base set 8
attribute @e[tag=e2_tmp,limit=1] minecraft:generic.armor base set 5
attribute @e[tag=e2_tmp,limit=1] minecraft:generic.movement_speed base set 0.25
attribute @e[tag=e2_tmp,limit=1] minecraft:generic.scale base set 1.2
execute store result entity @e[tag=e2_tmp,limit=1] Health double 1 run scoreboard players set #v e2_tmp 240
execute store result score @e[tag=e2_tmp,limit=1] e2_typeid run scoreboard players set #v e2_tmp 10
execute store result score @e[tag=e2_tmp,limit=1] e2_mlvl run scoreboard players set #v e2_tmp 6
tag @e[tag=e2_tmp,limit=1] remove e2_tmp
