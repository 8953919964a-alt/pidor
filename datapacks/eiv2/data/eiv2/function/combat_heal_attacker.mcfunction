execute store result score @a[tag=e2_atk,limit=1] e2_ph run data get entity @a[tag=e2_atk,limit=1] Health 10
scoreboard players operation @a[tag=e2_atk,limit=1] e2_vrem += #heal e2_tmp
scoreboard players operation #appl e2_tmp = @a[tag=e2_atk,limit=1] e2_vrem
scoreboard players operation #appl e2_tmp /= #c10 e2_tmp
scoreboard players operation #hvd e2_tmp = #appl e2_tmp
scoreboard players operation #hvd e2_tmp *= #c10 e2_tmp
execute if score #appl e2_tmp matches 1.. run scoreboard players operation @a[tag=e2_atk,limit=1] e2_vrem -= #hvd e2_tmp
execute if score #appl e2_tmp matches 1.. run scoreboard players operation @a[tag=e2_atk,limit=1] e2_ph += #appl e2_tmp
execute store result score @a[tag=e2_atk,limit=1] e2_mhpd run attribute @a[tag=e2_atk,limit=1] minecraft:max_health get 1
scoreboard players operation @a[tag=e2_atk,limit=1] e2_mhpd *= #c10 e2_tmp
execute if score @a[tag=e2_atk,limit=1] e2_ph > @a[tag=e2_atk,limit=1] e2_mhpd run scoreboard players operation @a[tag=e2_atk,limit=1] e2_ph = @a[tag=e2_atk,limit=1] e2_mhpd
execute if score #appl e2_tmp matches 1.. run scoreboard players set @a[tag=e2_atk,limit=1] e2_hflash 2
execute store result entity @a[tag=e2_atk,limit=1] Health double 0.1 run scoreboard players get @a[tag=e2_atk,limit=1] e2_ph
execute if score #appl e2_tmp matches 1.. at @a[tag=e2_atk,limit=1] run function eiv2:combat_popup_heal
