scoreboard players set #critf e2_tmp 0
scoreboard players set #swept e2_tmp 0
execute if score @a[tag=e2_atk,limit=1] e2_swing = #tickn e2_state run scoreboard players set #swept e2_tmp 1
execute unless score @a[tag=e2_atk,limit=1] e2_swing = #tickn e2_state run scoreboard players operation @a[tag=e2_atk,limit=1] e2_swing = #tickn e2_state
execute store result score @a[tag=e2_atk,limit=1] e2_mlvl run scoreboard players get @s e2_mlvl
execute store result score @a[tag=e2_atk,limit=1] e2_mtype run scoreboard players get @s e2_typeid
execute store result score #wdp e2_tmp run data get item entity @a[tag=e2_atk,limit=1] weapon.mainhand components."minecraft:custom_data".e2_dp 1
execute store result score #wdm e2_tmp run data get item entity @a[tag=e2_atk,limit=1] weapon.mainhand components."minecraft:custom_data".e2_dm 1
execute store result score #wcrit e2_tmp run data get item entity @a[tag=e2_atk,limit=1] weapon.mainhand components."minecraft:custom_data".e2_crit 1
execute store result score #wvamp e2_tmp run data get item entity @a[tag=e2_atk,limit=1] weapon.mainhand components."minecraft:custom_data".e2_vamp 1
execute store result score #wtag e2_tmp run data get item entity @a[tag=e2_atk,limit=1] weapon.mainhand components."minecraft:custom_data".e2_tag 1
execute store result score #curhp e2_tmp run data get entity @s Health 10
scoreboard players operation #expd e2_tmp = #wdp e2_tmp
scoreboard players operation #expd e2_tmp += #wdm e2_tmp
scoreboard players set #dealt e2_tmp 0
scoreboard players set #fixf e2_tmp 0
execute if score @s e2_lasthp matches 1.. if score #curhp e2_tmp matches 1.. if score #expd e2_tmp matches 1.. run scoreboard players operation #dealt e2_tmp = @s e2_lasthp
execute if score #dealt e2_tmp matches 1.. run scoreboard players operation #dealt e2_tmp -= #curhp e2_tmp
execute if score #dealt e2_tmp > #expd e2_tmp run scoreboard players set #fixf e2_tmp 1
execute if score #fixf e2_tmp matches 1 run scoreboard players operation #curhp e2_tmp = @s e2_lasthp
execute if score #fixf e2_tmp matches 1 run scoreboard players operation #curhp e2_tmp -= #expd e2_tmp
execute if score #fixf e2_tmp matches 1 run execute store result entity @s Health double 0.1 run scoreboard players get #curhp e2_tmp
execute if score #swept e2_tmp matches 1 if score @s e2_lasthp matches 1.. run execute store result entity @s Health double 0.1 run scoreboard players get @s e2_lasthp
execute if score #swept e2_tmp matches 1 run return 0
execute if entity @s[tag=e2_boss] run scoreboard players operation @a[tag=e2_atk,limit=1] e2_bossdmg += #wdp e2_tmp
execute if entity @s[tag=e2_boss] run scoreboard players operation @a[tag=e2_atk,limit=1] e2_bossdmg += #wdm e2_tmp
execute store result score #roll e2_tmp run random value 1..100
execute if score #roll e2_tmp <= #wcrit e2_tmp run function eiv2:combat_crit
execute store result score #roll2 e2_tmp run random value 1..100
execute if score #wtag e2_tmp matches 1.. if score #roll2 e2_tmp <= #wtag e2_tmp run function eiv2:combat_taghit
scoreboard players operation #heal e2_tmp = #wdp e2_tmp
scoreboard players operation #heal e2_tmp += #wdm e2_tmp
scoreboard players operation #heal e2_tmp *= #wvamp e2_tmp
scoreboard players operation #heal e2_tmp /= #c10 e2_tmp
# vamp: #heal в сотых HP, остаток копим в heal_attacker
execute if score #wvamp e2_tmp matches 1.. if score #heal e2_tmp matches 1.. run function eiv2:combat_heal_attacker
execute if score @s e2_typeid matches 10 if score @s e2_tmp matches 0 run function eiv2:combat_captain_summon
execute unless score #critf e2_tmp matches 1 run function eiv2:combat_popup_normal
function eiv2:combat_nameplate_prep
execute store result score @s e2_lasthp run data get entity @s Health 10
