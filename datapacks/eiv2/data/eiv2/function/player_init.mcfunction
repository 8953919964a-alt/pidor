scoreboard players set @s e2_lvl 1
scoreboard players set @s e2_xp 0
scoreboard players set @s e2_need 120
scoreboard players set @s e2_money 50
scoreboard players set @s e2_cls 0
scoreboard players set @s e2_qstage 0
scoreboard players set @s e2_qprog 0
scoreboard players set @s e2_qneed 0
scoreboard players set @s e2_recipes 0
scoreboard players set @s e2_raidkills 0
scoreboard players set @s e2_pend 0
scoreboard players set @s e2_hst 0
scoreboard players set @s e2_fcd 0
scoreboard players set @s e2_vflag 0
scoreboard players set @s e2_mhpdisp 20
scoreboard players set @s e2_mtype 0
scoreboard players set @s e2_bk 0
scoreboard players set @s e2_pit_mage 0
scoreboard players set @s e2_pit_hybrid 0
scoreboard players set @s e2_pit_phys 0
scoreboard players set @s e2_pit_baron 0
scoreboard players set @s e2_pit_raid 0
scoreboard players set @s e2_pit_storm 0
scoreboard players set @s e2_pit_colossus 0
scoreboard players set @s e2_pit_broodmother 0
scoreboard players set @s e2_pit_nightlord 0
scoreboard players set @s e2_pit_abyss 0
scoreboard players set @s e2_bossdmg 0
scoreboard players set @s e2_vrem 0
scoreboard players set @s e2_vshow 0
effect clear @s
experience set @s 0 levels
experience set @s 0 points
scoreboard players set @s e2_ghp 0
scoreboard players set @s e2_gres 0
scoreboard players set @s e2_marm 0
scoreboard players set @s e2_wdp 0
scoreboard players set @s e2_wdm 0
scoreboard players set @s e2_wcrit 0
scoreboard players set @s e2_wvamp 0
scoreboard players set @s e2_wtag 0
attribute @s minecraft:max_health base set 20
scoreboard players set #h20 e2_tmp 20
execute store result entity @s Health float 1 run scoreboard players get #h20 e2_tmp
data modify entity @s foodLevel set value 20
data modify entity @s foodSaturationLevel set value 20.0f
gamemode survival @s
spawnpoint @s 991 71 178
tp @s 991 71 178
give @s minecraft:carrot_on_a_stick[minecraft:custom_data={e2_menu:1b},minecraft:custom_name='{"text":"Меню Эйвары","color":"yellow"}',minecraft:lore=['{"text":"ПКМ рядом с NPC","color":"gray"}']] 1
give @s minecraft:bread[minecraft:custom_data={"e2_item":"bread2","e2_tier":0,"e2_enh":0,"e2_dp":0,"e2_dm":0,"e2_crit":0,"e2_vamp":0,"e2_tag":0,"e2_par":0,"e2_marm":0,"e2_res":0,"e2_hp":0,"e2_bdp":0,"e2_bdm":0,"e2_bpar":0,"e2_bmarm":0,"e2_bhp":0,"e2_bres":0,"e2_bcrit":0,"e2_bvamp":0},minecraft:custom_model_data={"floats":[2051.0f]},minecraft:custom_name='{"text":"Хлеб","color":"white","italic":false}',minecraft:lore=['{"text":"Материал • Ресурс","color":"gray","italic":false}','{"text":"","color":"gray","italic":false}'],minecraft:unbreakable={}] 6
tellraw @s [{"text":"⚓ Эйвара II: Портовый город","color":"gold","bold":true}]
tellraw @s [{"text":"ПКМ по груди NPC. v76 · diag: /trigger e2_trig set 200","color":"gray"}]
playsound minecraft:ui.button.click master @s
