execute store result score @a[tag=e2_atk,limit=1] e2_ph run data get entity @a[tag=e2_atk,limit=1] Health 10
scoreboard players operation @a[tag=e2_atk,limit=1] e2_ph += #heal e2_tmp
execute store result entity @a[tag=e2_atk,limit=1] Health double 0.1 run scoreboard players get @a[tag=e2_atk,limit=1] e2_ph
scoreboard players operation #hv e2_tmp = #heal e2_tmp
scoreboard players operation #hv e2_tmp /= #10 e2_state
execute if score #hv e2_tmp matches 1.. run scoreboard players operation @a[tag=e2_atk,limit=1] e2_vshow += #hv e2_tmp
execute if score #hv e2_tmp matches 1.. at @a[tag=e2_atk,limit=1] run function eiv2:combat_popup_heal
