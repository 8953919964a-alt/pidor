execute unless score @s e2_money matches 3.. run tellraw @s [{"text":"Не хватает монет.","color":"red"}]
execute unless score @s e2_money matches 3.. run return 0
scoreboard players remove @s e2_money 3
give @s minecraft:bread[minecraft:custom_data={"e2_item":"bread2","e2_tier":0,"e2_enh":0,"e2_dp":0,"e2_dm":0,"e2_crit":0,"e2_vamp":0,"e2_tag":0,"e2_par":0,"e2_marm":0,"e2_res":0,"e2_hp":0,"e2_bdp":0,"e2_bdm":0,"e2_bpar":0,"e2_bmarm":0,"e2_bhp":0,"e2_bres":0,"e2_bcrit":0,"e2_bvamp":0},minecraft:custom_model_data={"floats":[2051.0f]},minecraft:custom_name='{"text":"Хлеб","color":"white","italic":false}',minecraft:lore=['{"text":"Материал • Ресурс","color":"gray","italic":false}','{"text":"","color":"gray","italic":false}'],minecraft:unbreakable={}] 1
playsound minecraft:entity.experience_orb.pickup master @s ~ ~ ~ 0.6 1.5
