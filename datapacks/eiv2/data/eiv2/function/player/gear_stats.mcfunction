scoreboard players set @s e2_marm 0
scoreboard players set @s e2_gres 0
execute store result score #g e2_tmp run data get entity @s Inventory[{Slot:103b}].components."minecraft:custom_data".e2_marm 1
scoreboard players operation @s e2_marm += #g e2_tmp
execute store result score #g e2_tmp run data get entity @s Inventory[{Slot:103b}].components."minecraft:custom_data".e2_res 1
scoreboard players operation @s e2_gres += #g e2_tmp
execute store result score #g e2_tmp run data get entity @s Inventory[{Slot:102b}].components."minecraft:custom_data".e2_marm 1
scoreboard players operation @s e2_marm += #g e2_tmp
execute store result score #g e2_tmp run data get entity @s Inventory[{Slot:102b}].components."minecraft:custom_data".e2_res 1
scoreboard players operation @s e2_gres += #g e2_tmp
execute store result score #g e2_tmp run data get entity @s Inventory[{Slot:101b}].components."minecraft:custom_data".e2_marm 1
scoreboard players operation @s e2_marm += #g e2_tmp
execute store result score #g e2_tmp run data get entity @s Inventory[{Slot:101b}].components."minecraft:custom_data".e2_res 1
scoreboard players operation @s e2_gres += #g e2_tmp
execute store result score #g e2_tmp run data get entity @s Inventory[{Slot:100b}].components."minecraft:custom_data".e2_marm 1
scoreboard players operation @s e2_marm += #g e2_tmp
execute store result score #g e2_tmp run data get entity @s Inventory[{Slot:100b}].components."minecraft:custom_data".e2_res 1
scoreboard players operation @s e2_gres += #g e2_tmp
execute store result score #g e2_tmp run data get entity @s Inventory[{Slot:-106b}].components."minecraft:custom_data".e2_marm 1
scoreboard players operation @s e2_marm += #g e2_tmp
execute store result score #g e2_tmp run data get entity @s Inventory[{Slot:-106b}].components."minecraft:custom_data".e2_res 1
scoreboard players operation @s e2_gres += #g e2_tmp
