execute if score @s hst matches 0 store result score @s hpm run attribute @s minecraft:max_health get 10
scoreboard players set @s rg 0
scoreboard players set #a tmp 0
execute store result score #a tmp run data get entity @s Inventory[{Slot:100b}].components."minecraft:custom_data".reg 10
execute if data entity @s Inventory[{Slot:100b}].components."minecraft:custom_data".reg10 store result score #a tmp run data get entity @s Inventory[{Slot:100b}].components."minecraft:custom_data".reg10
scoreboard players operation @s rg += #a tmp
scoreboard players set #a tmp 0
execute store result score #a tmp run data get entity @s Inventory[{Slot:101b}].components."minecraft:custom_data".reg 10
execute if data entity @s Inventory[{Slot:101b}].components."minecraft:custom_data".reg10 store result score #a tmp run data get entity @s Inventory[{Slot:101b}].components."minecraft:custom_data".reg10
scoreboard players operation @s rg += #a tmp
scoreboard players set #a tmp 0
execute store result score #a tmp run data get entity @s Inventory[{Slot:102b}].components."minecraft:custom_data".reg 10
execute if data entity @s Inventory[{Slot:102b}].components."minecraft:custom_data".reg10 store result score #a tmp run data get entity @s Inventory[{Slot:102b}].components."minecraft:custom_data".reg10
scoreboard players operation @s rg += #a tmp
scoreboard players set #a tmp 0
execute store result score #a tmp run data get entity @s Inventory[{Slot:103b}].components."minecraft:custom_data".reg 10
execute if data entity @s Inventory[{Slot:103b}].components."minecraft:custom_data".reg10 store result score #a tmp run data get entity @s Inventory[{Slot:103b}].components."minecraft:custom_data".reg10
scoreboard players operation @s rg += #a tmp
scoreboard players operation @s rg += @s rgf
scoreboard players operation @s rgf = @s rg
scoreboard players operation @s rgf %= #10 mx
scoreboard players operation @s rg /= #10 mx
scoreboard players operation @s pend += @s rg
