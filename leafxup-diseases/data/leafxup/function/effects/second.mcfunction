scoreboard players set @s ld_sec_tick 0
function leafxup:count
scoreboard players operation @s ld_tsec = @s ld_time
scoreboard players operation @s ld_tsec /= #20 ld_var
scoreboard players operation @s ld_bar = @s ld_time
scoreboard players operation @s ld_bar *= #10000 ld_var
execute if score @s ld_interval matches 1.. run scoreboard players operation @s ld_bar /= @s ld_interval
bossbar set leafxup:timer players @a
execute store result storage leafxup:tmp v int 1 run scoreboard players get @s ld_bar
function leafxup:bossbar_macro with storage leafxup:tmp
execute unless score @s d_anos matches 1 run title @s actionbar {"text":"🦠 Болезней: ","color":"red","extra":[{"score":{"name":"@s","objective":"ld_count"},"color":"gold"},{"text":"/30 | Следующая болезнь через ","color":"white"},{"score":{"name":"@s","objective":"ld_tsec"},"color":"gold"},{"text":" сек","color":"white"}]}
execute if score @s d_blind matches 1 run effect give @s minecraft:blindness 2 0 true
execute if score @s d_arthr matches 1 run effect give @s minecraft:mining_fatigue 2 0 true
execute if score @s d_scolio matches 1 run effect give @s minecraft:nausea 2 0 true
execute if score @s d_leg matches 1 run effect give @s minecraft:slowness 2 4 true
execute if score @s d_leg matches 1 run effect give @s minecraft:jump_boost 2 1 true
execute if score @s d_off matches 1 run item replace entity @s weapon.offhand with air
execute if score @s ld_narco_cd matches 1.. run scoreboard players remove @s ld_narco_cd 1
execute if score @s ld_schiz_cd matches 1.. run scoreboard players remove @s ld_schiz_cd 1
execute if score @s ld_vert_cd matches 1.. run scoreboard players remove @s ld_vert_cd 1
execute if score @s ld_tour_cd matches 1.. run scoreboard players remove @s ld_tour_cd 1
execute if score @s ld_cp_cd matches 1.. run scoreboard players remove @s ld_cp_cd 1
execute if score @s ld_adhd_cd matches 1.. run scoreboard players remove @s ld_adhd_cd 1
execute if score @s ld_dement_cd matches 1.. run scoreboard players remove @s ld_dement_cd 1
execute if score @s ld_pollen_cd matches 1.. run scoreboard players remove @s ld_pollen_cd 1
execute if score @s ld_klepto_cd matches 1.. run scoreboard players remove @s ld_klepto_cd 1
execute if score @s d_canc matches 1 run function leafxup:effects/cancer_tick
execute if score @s d_asthma matches 1 run function leafxup:effects/asthma_tick
execute if score @s d_pollen matches 1 run function leafxup:effects/pollen_tick
execute store result score #r ld_var run random value 1..90
execute if score #r ld_var matches 1 if score @s d_narco matches 1 if score @s ld_narco_cd matches ..0 run function leafxup:effects/narcolepsy
execute store result score #r ld_var run random value 1..25
execute if score #r ld_var matches 1 if score @s d_schiz matches 1 if score @s ld_schiz_cd matches ..0 run function leafxup:effects/schiz_event
execute store result score #r ld_var run random value 1..40
execute if score #r ld_var matches 1 if score @s d_vert matches 1 if score @s ld_vert_cd matches ..0 run function leafxup:effects/vertigo
execute store result score #r ld_var run random value 1..3
execute if score #r ld_var matches 1 if score @s d_cp matches 1 if score @s ld_cp_cd matches ..0 run function leafxup:effects/cp_event
execute store result score #r ld_var run random value 1..60
execute if score #r ld_var matches 1 if score @s d_tour matches 1 if score @s ld_tour_cd matches ..0 run function leafxup:effects/tour_event
execute if score @s d_adhd matches 1 if score @s ld_adhd_cd matches ..0 run function leafxup:effects/adhd_event
execute if score @s d_dement matches 1 if score @s ld_dement_cd matches ..0 run function leafxup:effects/dementia_event
execute if score @s d_klepto matches 1 run function leafxup:effects/klepto_tick
execute if score @s d_seiz matches 1 if score @s ld_food matches ..6 run function leafxup:effects/seizure_check
