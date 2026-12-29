execute store result score @a[tag=e2_atk,limit=1] e2_ph run data get entity @a[tag=e2_atk,limit=1] Health 10
scoreboard players operation @a[tag=e2_atk,limit=1] e2_ph += #heal e2_tmp
execute store result entity @a[tag=e2_atk,limit=1] Health double 0.1 run scoreboard players get @a[tag=e2_atk,limit=1] e2_ph
