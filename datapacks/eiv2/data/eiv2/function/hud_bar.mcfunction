execute store result score @s e2_mhpd run attribute @s minecraft:max_health get 1
scoreboard players operation @s e2_hpd = @s e2_ph
scoreboard players operation @s e2_hpd /= #c10 e2_tmp
execute store result score #wdp_h e2_tmp run data get entity @s SelectedItem.components."minecraft:custom_data".e2_dp 1
execute store result score #wdm_h e2_tmp run data get entity @s SelectedItem.components."minecraft:custom_data".e2_dm 1
scoreboard players operation #wd_h e2_tmp = #wdp_h e2_tmp
scoreboard players operation #wd_h e2_tmp += #wdm_h e2_tmp
scoreboard players operation #wd_h e2_tmp /= #10 e2_state
execute store result score @s e2_critv run data get entity @s SelectedItem.components."minecraft:custom_data".e2_crit 1
execute store result score @s e2_vampv run data get entity @s SelectedItem.components."minecraft:custom_data".e2_vamp 1
$title @s actionbar {"text":"","extra":[{"text":"+$(heal) ","color":"green","bold":true,"italic":false},{"text":"❤ ","color":"red","italic":false},{"score":{"name":"@s","objective":"e2_hpd"},"color":"red"},{"text":"/","color":"gray","italic":false},{"score":{"name":"@s","objective":"e2_mhpd"},"color":"red"},{"text":"  Ур.","color":"aqua","italic":false},{"score":{"name":"@s","objective":"e2_lvl"},"color":"yellow"},{"text":"  XP ","color":"green","italic":false},{"score":{"name":"@s","objective":"e2_xp"},"color":"green"},{"text":"/","color":"gray","italic":false},{"score":{"name":"@s","objective":"e2_need"},"color":"green"}]}
