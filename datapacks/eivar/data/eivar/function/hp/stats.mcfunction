scoreboard players set @s crit 5
scoreboard players set @s vamp 0
scoreboard players set @s req 0
execute store result score @s req run data get entity @s SelectedItem.components."minecraft:custom_data".req
scoreboard players set #a tmp 0
execute store result score #a tmp run data get entity @s SelectedItem.components."minecraft:custom_data".crit
scoreboard players operation @s crit += #a tmp
scoreboard players set #a tmp 0
execute store result score #a tmp run data get entity @s SelectedItem.components."minecraft:custom_data".vamp
scoreboard players operation @s vamp += #a tmp
