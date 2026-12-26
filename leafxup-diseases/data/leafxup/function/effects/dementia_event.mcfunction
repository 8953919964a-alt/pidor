execute store result score @s ld_sel run data get entity @s SelectedItemSlot
execute store result score #r ld_var run random value 0..8
execute if score @s ld_sel matches 0 if score #r ld_var matches 0 run scoreboard players set #r ld_var 1
execute if score @s ld_sel matches 1 if score #r ld_var matches 1 run scoreboard players set #r ld_var 2
execute if score @s ld_sel matches 2 if score #r ld_var matches 2 run scoreboard players set #r ld_var 3
execute if score @s ld_sel matches 3 if score #r ld_var matches 3 run scoreboard players set #r ld_var 4
execute if score @s ld_sel matches 4 if score #r ld_var matches 4 run scoreboard players set #r ld_var 5
execute if score @s ld_sel matches 5 if score #r ld_var matches 5 run scoreboard players set #r ld_var 6
execute if score @s ld_sel matches 6 if score #r ld_var matches 6 run scoreboard players set #r ld_var 7
execute if score @s ld_sel matches 7 if score #r ld_var matches 7 run scoreboard players set #r ld_var 8
execute if score @s ld_sel matches 8 if score #r ld_var matches 8 run scoreboard players set #r ld_var 0
execute if data entity @s SelectedItem.id run function leafxup:effects/dementia_do
execute unless data entity @s SelectedItem.id run scoreboard players set @s ld_dement_cd 10
