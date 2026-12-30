function eiv2:player_gear_stats
function eiv2:player_gap_aura
attribute @s minecraft:attack_speed base set 1024
scoreboard players operation @s e2_tmp = @s e2_lvl
scoreboard players operation @s e2_tmp -= #c1 e2_tmp
scoreboard players operation @s e2_tmp *= #c3 e2_tmp
scoreboard players operation @s e2_tmp += #c20 e2_tmp
scoreboard players operation @s e2_tmp += @s e2_ghp
execute store result storage e2:tmph hp int 1 run scoreboard players get @s e2_tmp
scoreboard players operation @s e2_mhpdisp = @s e2_tmp
function eiv2:player_sethp with storage e2:tmph
scoreboard players operation @s e2_mhpd = @s e2_mhpdisp
scoreboard players operation @s e2_mhp10 = @s e2_mhpdisp
scoreboard players operation @s e2_mhp10 *= #c10 e2_tmp
execute store result score @s e2_sat10 run data get entity @s saturationLevel 10
execute store result score @s e2_food run data get entity @s foodLevel 1
execute store result score @s e2_ph run data get entity @s Health 10
scoreboard players operation #mt e2_tmp = @s e2_mhpdisp
scoreboard players operation #mt e2_tmp *= #c10 e2_tmp
scoreboard players operation #over e2_tmp = @s e2_ph
scoreboard players operation #over e2_tmp -= #mt e2_tmp
execute store result storage e2:ovx v double 0.1 run scoreboard players get #over e2_tmp
execute if score #over e2_tmp matches 1.. run function eiv2:player_clamp_over with storage e2:ovx

execute store result score #bits e2_tmp run scoreboard players get @s e2_recipes
scoreboard players set #bit3 e2_tmp 8
scoreboard players operation #q e2_tmp = #bits e2_tmp
scoreboard players operation #q e2_tmp /= #bit3 e2_tmp
scoreboard players operation #q e2_tmp %= #c2 e2_tmp
scoreboard players operation #bits e2_tmp = #q e2_tmp
scoreboard players operation #bits e2_tmp *= #bit3 e2_tmp
execute if score #bits e2_tmp matches 0 if items entity @s container.* *[custom_data~{e2_recipe:"rec_axe_t2l"}] run function eiv2:unlock_rec_axe_t2l
execute store result score #bits e2_tmp run scoreboard players get @s e2_recipes
scoreboard players set #bit4 e2_tmp 16
scoreboard players operation #q e2_tmp = #bits e2_tmp
scoreboard players operation #q e2_tmp /= #bit4 e2_tmp
scoreboard players operation #q e2_tmp %= #c2 e2_tmp
scoreboard players operation #bits e2_tmp = #q e2_tmp
scoreboard players operation #bits e2_tmp *= #bit4 e2_tmp
execute if score #bits e2_tmp matches 0 if items entity @s container.* *[custom_data~{e2_recipe:"rec_axe_t2m"}] run function eiv2:unlock_rec_axe_t2m
execute store result score #bits e2_tmp run scoreboard players get @s e2_recipes
scoreboard players set #bit16 e2_tmp 65536
scoreboard players operation #q e2_tmp = #bits e2_tmp
scoreboard players operation #q e2_tmp /= #bit16 e2_tmp
scoreboard players operation #q e2_tmp %= #c2 e2_tmp
scoreboard players operation #bits e2_tmp = #q e2_tmp
scoreboard players operation #bits e2_tmp *= #bit16 e2_tmp
execute if score #bits e2_tmp matches 0 if items entity @s container.* *[custom_data~{e2_recipe:"rec_axe_t3"}] run function eiv2:unlock_rec_axe_t3
execute store result score #bits e2_tmp run scoreboard players get @s e2_recipes
scoreboard players set #bit14 e2_tmp 16384
scoreboard players operation #q e2_tmp = #bits e2_tmp
scoreboard players operation #q e2_tmp /= #bit14 e2_tmp
scoreboard players operation #q e2_tmp %= #c2 e2_tmp
scoreboard players operation #bits e2_tmp = #q e2_tmp
scoreboard players operation #bits e2_tmp *= #bit14 e2_tmp
execute if score #bits e2_tmp matches 0 if items entity @s container.* *[custom_data~{e2_recipe:"rec_boots_t2m"}] run function eiv2:unlock_rec_boots_t2m
execute store result score #bits e2_tmp run scoreboard players get @s e2_recipes
scoreboard players set #bit10 e2_tmp 1024
scoreboard players operation #q e2_tmp = #bits e2_tmp
scoreboard players operation #q e2_tmp /= #bit10 e2_tmp
scoreboard players operation #q e2_tmp %= #c2 e2_tmp
scoreboard players operation #bits e2_tmp = #q e2_tmp
scoreboard players operation #bits e2_tmp *= #bit10 e2_tmp
execute if score #bits e2_tmp matches 0 if items entity @s container.* *[custom_data~{e2_recipe:"rec_boots_t2p"}] run function eiv2:unlock_rec_boots_t2p
execute store result score #bits e2_tmp run scoreboard players get @s e2_recipes
scoreboard players set #bit21 e2_tmp 2097152
scoreboard players operation #q e2_tmp = #bits e2_tmp
scoreboard players operation #q e2_tmp /= #bit21 e2_tmp
scoreboard players operation #q e2_tmp %= #c2 e2_tmp
scoreboard players operation #bits e2_tmp = #q e2_tmp
scoreboard players operation #bits e2_tmp *= #bit21 e2_tmp
execute if score #bits e2_tmp matches 0 if items entity @s container.* *[custom_data~{e2_recipe:"rec_boots_t3"}] run function eiv2:unlock_rec_boots_t3
execute store result score #bits e2_tmp run scoreboard players get @s e2_recipes
scoreboard players set #bit12 e2_tmp 4096
scoreboard players operation #q e2_tmp = #bits e2_tmp
scoreboard players operation #q e2_tmp /= #bit12 e2_tmp
scoreboard players operation #q e2_tmp %= #c2 e2_tmp
scoreboard players operation #bits e2_tmp = #q e2_tmp
scoreboard players operation #bits e2_tmp *= #bit12 e2_tmp
execute if score #bits e2_tmp matches 0 if items entity @s container.* *[custom_data~{e2_recipe:"rec_chest_t2m"}] run function eiv2:unlock_rec_chest_t2m
execute store result score #bits e2_tmp run scoreboard players get @s e2_recipes
scoreboard players set #bit8 e2_tmp 256
scoreboard players operation #q e2_tmp = #bits e2_tmp
scoreboard players operation #q e2_tmp /= #bit8 e2_tmp
scoreboard players operation #q e2_tmp %= #c2 e2_tmp
scoreboard players operation #bits e2_tmp = #q e2_tmp
scoreboard players operation #bits e2_tmp *= #bit8 e2_tmp
execute if score #bits e2_tmp matches 0 if items entity @s container.* *[custom_data~{e2_recipe:"rec_chest_t2p"}] run function eiv2:unlock_rec_chest_t2p
execute store result score #bits e2_tmp run scoreboard players get @s e2_recipes
scoreboard players set #bit19 e2_tmp 524288
scoreboard players operation #q e2_tmp = #bits e2_tmp
scoreboard players operation #q e2_tmp /= #bit19 e2_tmp
scoreboard players operation #q e2_tmp %= #c2 e2_tmp
scoreboard players operation #bits e2_tmp = #q e2_tmp
scoreboard players operation #bits e2_tmp *= #bit19 e2_tmp
execute if score #bits e2_tmp matches 0 if items entity @s container.* *[custom_data~{e2_recipe:"rec_chest_t3"}] run function eiv2:unlock_rec_chest_t3
execute store result score #bits e2_tmp run scoreboard players get @s e2_recipes
scoreboard players set #bit11 e2_tmp 2048
scoreboard players operation #q e2_tmp = #bits e2_tmp
scoreboard players operation #q e2_tmp /= #bit11 e2_tmp
scoreboard players operation #q e2_tmp %= #c2 e2_tmp
scoreboard players operation #bits e2_tmp = #q e2_tmp
scoreboard players operation #bits e2_tmp *= #bit11 e2_tmp
execute if score #bits e2_tmp matches 0 if items entity @s container.* *[custom_data~{e2_recipe:"rec_helm_t2m"}] run function eiv2:unlock_rec_helm_t2m
execute store result score #bits e2_tmp run scoreboard players get @s e2_recipes
scoreboard players set #bit7 e2_tmp 128
scoreboard players operation #q e2_tmp = #bits e2_tmp
scoreboard players operation #q e2_tmp /= #bit7 e2_tmp
scoreboard players operation #q e2_tmp %= #c2 e2_tmp
scoreboard players operation #bits e2_tmp = #q e2_tmp
scoreboard players operation #bits e2_tmp *= #bit7 e2_tmp
execute if score #bits e2_tmp matches 0 if items entity @s container.* *[custom_data~{e2_recipe:"rec_helm_t2p"}] run function eiv2:unlock_rec_helm_t2p
execute store result score #bits e2_tmp run scoreboard players get @s e2_recipes
scoreboard players set #bit18 e2_tmp 262144
scoreboard players operation #q e2_tmp = #bits e2_tmp
scoreboard players operation #q e2_tmp /= #bit18 e2_tmp
scoreboard players operation #q e2_tmp %= #c2 e2_tmp
scoreboard players operation #bits e2_tmp = #q e2_tmp
scoreboard players operation #bits e2_tmp *= #bit18 e2_tmp
execute if score #bits e2_tmp matches 0 if items entity @s container.* *[custom_data~{e2_recipe:"rec_helm_t3"}] run function eiv2:unlock_rec_helm_t3
execute store result score #bits e2_tmp run scoreboard players get @s e2_recipes
scoreboard players set #bit13 e2_tmp 8192
scoreboard players operation #q e2_tmp = #bits e2_tmp
scoreboard players operation #q e2_tmp /= #bit13 e2_tmp
scoreboard players operation #q e2_tmp %= #c2 e2_tmp
scoreboard players operation #bits e2_tmp = #q e2_tmp
scoreboard players operation #bits e2_tmp *= #bit13 e2_tmp
execute if score #bits e2_tmp matches 0 if items entity @s container.* *[custom_data~{e2_recipe:"rec_legs_t2m"}] run function eiv2:unlock_rec_legs_t2m
execute store result score #bits e2_tmp run scoreboard players get @s e2_recipes
scoreboard players set #bit9 e2_tmp 512
scoreboard players operation #q e2_tmp = #bits e2_tmp
scoreboard players operation #q e2_tmp /= #bit9 e2_tmp
scoreboard players operation #q e2_tmp %= #c2 e2_tmp
scoreboard players operation #bits e2_tmp = #q e2_tmp
scoreboard players operation #bits e2_tmp *= #bit9 e2_tmp
execute if score #bits e2_tmp matches 0 if items entity @s container.* *[custom_data~{e2_recipe:"rec_legs_t2p"}] run function eiv2:unlock_rec_legs_t2p
execute store result score #bits e2_tmp run scoreboard players get @s e2_recipes
scoreboard players set #bit20 e2_tmp 1048576
scoreboard players operation #q e2_tmp = #bits e2_tmp
scoreboard players operation #q e2_tmp /= #bit20 e2_tmp
scoreboard players operation #q e2_tmp %= #c2 e2_tmp
scoreboard players operation #bits e2_tmp = #q e2_tmp
scoreboard players operation #bits e2_tmp *= #bit20 e2_tmp
execute if score #bits e2_tmp matches 0 if items entity @s container.* *[custom_data~{e2_recipe:"rec_legs_t3"}] run function eiv2:unlock_rec_legs_t3
execute store result score #bits e2_tmp run scoreboard players get @s e2_recipes
scoreboard players set #bit0 e2_tmp 1
scoreboard players operation #q e2_tmp = #bits e2_tmp
scoreboard players operation #q e2_tmp /= #bit0 e2_tmp
scoreboard players operation #q e2_tmp %= #c2 e2_tmp
scoreboard players operation #bits e2_tmp = #q e2_tmp
scoreboard players operation #bits e2_tmp *= #bit0 e2_tmp
execute if score #bits e2_tmp matches 0 if items entity @s container.* *[custom_data~{e2_recipe:"rec_living_gold"}] run function eiv2:unlock_rec_living_gold
execute store result score #bits e2_tmp run scoreboard players get @s e2_recipes
scoreboard players set #bit5 e2_tmp 32
scoreboard players operation #q e2_tmp = #bits e2_tmp
scoreboard players operation #q e2_tmp /= #bit5 e2_tmp
scoreboard players operation #q e2_tmp %= #c2 e2_tmp
scoreboard players operation #bits e2_tmp = #q e2_tmp
scoreboard players operation #bits e2_tmp *= #bit5 e2_tmp
execute if score #bits e2_tmp matches 0 if items entity @s container.* *[custom_data~{e2_recipe:"rec_scep_t2"}] run function eiv2:unlock_rec_scep_t2
execute store result score #bits e2_tmp run scoreboard players get @s e2_recipes
scoreboard players set #bit6 e2_tmp 64
scoreboard players operation #q e2_tmp = #bits e2_tmp
scoreboard players operation #q e2_tmp /= #bit6 e2_tmp
scoreboard players operation #q e2_tmp %= #c2 e2_tmp
scoreboard players operation #bits e2_tmp = #q e2_tmp
scoreboard players operation #bits e2_tmp *= #bit6 e2_tmp
execute if score #bits e2_tmp matches 0 if items entity @s container.* *[custom_data~{e2_recipe:"rec_staff_t2m"}] run function eiv2:unlock_rec_staff_t2m
execute store result score #bits e2_tmp run scoreboard players get @s e2_recipes
scoreboard players set #bit17 e2_tmp 131072
scoreboard players operation #q e2_tmp = #bits e2_tmp
scoreboard players operation #q e2_tmp /= #bit17 e2_tmp
scoreboard players operation #q e2_tmp %= #c2 e2_tmp
scoreboard players operation #bits e2_tmp = #q e2_tmp
scoreboard players operation #bits e2_tmp *= #bit17 e2_tmp
execute if score #bits e2_tmp matches 0 if items entity @s container.* *[custom_data~{e2_recipe:"rec_staff_t3"}] run function eiv2:unlock_rec_staff_t3
execute store result score #bits e2_tmp run scoreboard players get @s e2_recipes
scoreboard players set #bit1 e2_tmp 2
scoreboard players operation #q e2_tmp = #bits e2_tmp
scoreboard players operation #q e2_tmp /= #bit1 e2_tmp
scoreboard players operation #q e2_tmp %= #c2 e2_tmp
scoreboard players operation #bits e2_tmp = #q e2_tmp
scoreboard players operation #bits e2_tmp *= #bit1 e2_tmp
execute if score #bits e2_tmp matches 0 if items entity @s container.* *[custom_data~{e2_recipe:"rec_sword_t2l"}] run function eiv2:unlock_rec_sword_t2l
execute store result score #bits e2_tmp run scoreboard players get @s e2_recipes
scoreboard players set #bit2 e2_tmp 4
scoreboard players operation #q e2_tmp = #bits e2_tmp
scoreboard players operation #q e2_tmp /= #bit2 e2_tmp
scoreboard players operation #q e2_tmp %= #c2 e2_tmp
scoreboard players operation #bits e2_tmp = #q e2_tmp
scoreboard players operation #bits e2_tmp *= #bit2 e2_tmp
execute if score #bits e2_tmp matches 0 if items entity @s container.* *[custom_data~{e2_recipe:"rec_sword_t2m"}] run function eiv2:unlock_rec_sword_t2m
execute store result score #bits e2_tmp run scoreboard players get @s e2_recipes
scoreboard players set #bit15 e2_tmp 32768
scoreboard players operation #q e2_tmp = #bits e2_tmp
scoreboard players operation #q e2_tmp /= #bit15 e2_tmp
scoreboard players operation #q e2_tmp %= #c2 e2_tmp
scoreboard players operation #bits e2_tmp = #q e2_tmp
scoreboard players operation #bits e2_tmp *= #bit15 e2_tmp
execute if score #bits e2_tmp matches 0 if items entity @s container.* *[custom_data~{e2_recipe:"rec_sword_t3"}] run function eiv2:unlock_rec_sword_t3