scoreboard players set @s ld_ocd_task 0
scoreboard players set @s d_blind 0
scoreboard players set @s d_color 0
scoreboard players set @s d_deaf 0
scoreboard players set @s d_diab 0
scoreboard players set @s d_schiz 0
scoreboard players set @s d_mute 0
scoreboard players set @s d_seiz 0
scoreboard players set @s d_canc 0
scoreboard players set @s d_ocd 0
scoreboard players set @s d_off 0
scoreboard players set @s d_leg 0
scoreboard players set @s d_dyslex 0
scoreboard players set @s d_short 0
scoreboard players set @s d_dement 0
scoreboard players set @s d_asthma 0
scoreboard players set @s d_cp 0
scoreboard players set @s d_narco 0
scoreboard players set @s d_park 0
scoreboard players set @s d_pollen 0
scoreboard players set @s d_insom 0
scoreboard players set @s d_arthr 0
scoreboard players set @s d_bone 0
scoreboard players set @s d_adhd 0
scoreboard players set @s d_tour 0
scoreboard players set @s d_vert 0
scoreboard players set @s d_prosop 0
scoreboard players set @s d_scolio 0
scoreboard players set @s d_klepto 0
scoreboard players set @s d_lact 0
scoreboard players set @s d_anos 0
attribute @s minecraft:max_health modifier remove leafxup:cancer_1
attribute @s minecraft:max_health modifier remove leafxup:cancer_2
attribute @s minecraft:max_health modifier remove leafxup:cancer_3
attribute @s minecraft:max_health modifier remove leafxup:cancer_4
attribute @s minecraft:max_health modifier remove leafxup:cancer_5
attribute @s minecraft:max_health modifier remove leafxup:cancer_6
attribute @s minecraft:max_health modifier remove leafxup:cancer_7
attribute @s minecraft:max_health modifier remove leafxup:cancer_8
attribute @s minecraft:max_health modifier remove leafxup:cancer_9
attribute @s minecraft:max_health modifier remove leafxup:cancer_10
attribute @s minecraft:scale modifier remove leafxup:short
attribute @s minecraft:entity_interaction_range modifier remove leafxup:short
attribute @s minecraft:block_interaction_range modifier remove leafxup:short
function leafxup:effects/clear_effects
scoreboard players set @s ld_cancer_stage 0
scoreboard players set @s ld_breath 10
execute unless score @s ld_interval matches 1.. run scoreboard players operation @s ld_interval = #interval ld_var
scoreboard players operation @s ld_time = @s ld_interval
function leafxup:count
tellraw @s {"text":"Все заболевания вылечены, таймер запущен заново.","color":"green"}
