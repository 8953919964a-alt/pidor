scoreboard players set @s e2_marm 0
scoreboard players set @s e2_gres 0
scoreboard players set @s e2_ghp 0
execute store result score #g e2_tmp run data get entity @s Inventory[{Slot:103b}].components."minecraft:custom_data".e2_marm 1
scoreboard players operation @s e2_marm += #g e2_tmp
execute store result score #g e2_tmp run data get entity @s Inventory[{Slot:103b}].components."minecraft:custom_data".e2_res 1
scoreboard players operation @s e2_gres += #g e2_tmp
execute store result score #g e2_tmp run data get entity @s Inventory[{Slot:103b}].components."minecraft:custom_data".e2_hp 1
scoreboard players operation @s e2_ghp += #g e2_tmp
execute store result score #g e2_tmp run data get entity @s Inventory[{Slot:102b}].components."minecraft:custom_data".e2_marm 1
scoreboard players operation @s e2_marm += #g e2_tmp
execute store result score #g e2_tmp run data get entity @s Inventory[{Slot:102b}].components."minecraft:custom_data".e2_res 1
scoreboard players operation @s e2_gres += #g e2_tmp
execute store result score #g e2_tmp run data get entity @s Inventory[{Slot:102b}].components."minecraft:custom_data".e2_hp 1
scoreboard players operation @s e2_ghp += #g e2_tmp
execute store result score #g e2_tmp run data get entity @s Inventory[{Slot:101b}].components."minecraft:custom_data".e2_marm 1
scoreboard players operation @s e2_marm += #g e2_tmp
execute store result score #g e2_tmp run data get entity @s Inventory[{Slot:101b}].components."minecraft:custom_data".e2_res 1
scoreboard players operation @s e2_gres += #g e2_tmp
execute store result score #g e2_tmp run data get entity @s Inventory[{Slot:101b}].components."minecraft:custom_data".e2_hp 1
scoreboard players operation @s e2_ghp += #g e2_tmp
execute store result score #g e2_tmp run data get entity @s Inventory[{Slot:100b}].components."minecraft:custom_data".e2_marm 1
scoreboard players operation @s e2_marm += #g e2_tmp
execute store result score #g e2_tmp run data get entity @s Inventory[{Slot:100b}].components."minecraft:custom_data".e2_res 1
scoreboard players operation @s e2_gres += #g e2_tmp
execute store result score #g e2_tmp run data get entity @s Inventory[{Slot:100b}].components."minecraft:custom_data".e2_hp 1
scoreboard players operation @s e2_ghp += #g e2_tmp
execute store result score #g e2_tmp run data get entity @s Inventory[{Slot:-106b}].components."minecraft:custom_data".e2_marm 1
scoreboard players operation @s e2_marm += #g e2_tmp
execute store result score #g e2_tmp run data get entity @s Inventory[{Slot:-106b}].components."minecraft:custom_data".e2_res 1
scoreboard players operation @s e2_gres += #g e2_tmp
execute store result score #g e2_tmp run data get entity @s Inventory[{Slot:-106b}].components."minecraft:custom_data".e2_hp 1
scoreboard players operation @s e2_ghp += #g e2_tmp
execute store result score #hdp e2_tmp run data get entity @s SelectedItem.components."minecraft:custom_data".e2_dp 1
execute store result score #hdm e2_tmp run data get entity @s SelectedItem.components."minecraft:custom_data".e2_dm 1
execute store result score #hv e2_tmp run data get entity @s SelectedItem.components."minecraft:custom_data".e2_vamp 1
execute store result score #hc e2_tmp run data get entity @s SelectedItem.components."minecraft:custom_data".e2_crit 1
execute store result score #ht e2_tmp run data get entity @s SelectedItem.components."minecraft:custom_data".e2_tag 1
scoreboard players operation @s e2_wdp = #hdp e2_tmp
scoreboard players operation @s e2_wdm = #hdm e2_tmp
scoreboard players operation @s e2_wvamp = #hv e2_tmp
scoreboard players operation @s e2_wcrit = #hc e2_tmp
scoreboard players operation @s e2_wtag = #ht e2_tmp
scoreboard players operation @s e2_heal100 = #hdp e2_tmp
scoreboard players operation @s e2_heal100 += #hdm e2_tmp
scoreboard players operation @s e2_heal100 *= #hv e2_tmp
scoreboard players operation @s e2_heal100 /= #c10 e2_tmp
execute store result storage e2:hud heal float 0.01 run scoreboard players get @s e2_heal100
