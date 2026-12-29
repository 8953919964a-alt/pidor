scoreboard players set #critf e2_tmp 0
execute store result score @a[tag=e2_atk,limit=1] e2_mlvl run scoreboard players get @s e2_mlvl
execute store result score @a[tag=e2_atk,limit=1] e2_mtype run scoreboard players get @s e2_typeid
execute store result score #wdp e2_tmp run data get entity @a[tag=e2_atk,limit=1] SelectedItem.components."minecraft:custom_data".e2_dp 1
execute store result score #wdm e2_tmp run data get entity @a[tag=e2_atk,limit=1] SelectedItem.components."minecraft:custom_data".e2_dm 1
execute store result score #wcrit e2_tmp run data get entity @a[tag=e2_atk,limit=1] SelectedItem.components."minecraft:custom_data".e2_crit 1
execute store result score #wvamp e2_tmp run data get entity @a[tag=e2_atk,limit=1] SelectedItem.components."minecraft:custom_data".e2_vamp 1
execute store result score #wtag e2_tmp run data get entity @a[tag=e2_atk,limit=1] SelectedItem.components."minecraft:custom_data".e2_tag 1
execute if entity @s[tag=e2_boss] run scoreboard players operation @a[tag=e2_atk,limit=1] e2_bossdmg += #wdp e2_tmp
execute if entity @s[tag=e2_boss] run scoreboard players operation @a[tag=e2_atk,limit=1] e2_bossdmg += #wdm e2_tmp
execute store result score #roll e2_tmp run random value 1..100
execute if score #roll e2_tmp <= #wcrit e2_tmp run function eiv2:combat_crit
execute store result score #roll2 e2_tmp run random value 1..100
execute if score #wtag e2_tmp matches 1.. if score #roll2 e2_tmp <= #wtag e2_tmp run function eiv2:combat_taghit
scoreboard players operation #heal e2_tmp = #wdp e2_tmp
scoreboard players operation #heal e2_tmp += #wdm e2_tmp
scoreboard players operation #heal e2_tmp *= #wvamp e2_tmp
scoreboard players operation #heal e2_tmp /= #c100 e2_tmp
execute if score #wvamp e2_tmp matches 1.. if score #heal e2_tmp matches 1.. run function eiv2:combat_heal_attacker
execute if score @s e2_typeid matches 10 if score @s e2_tmp matches 0 run function eiv2:combat_captain_summon
execute unless score #critf e2_tmp matches 1 run function eiv2:combat_popup_normal
function eiv2:combat_nameplate_prep
