execute unless score @s e2_money matches 12.. run tellraw @s [{"text":"Не хватает монет.","color":"red"}]
execute unless score @s e2_money matches 12.. run return 0
scoreboard players remove @s e2_money 12
give @s minecraft:potion[minecraft:custom_data={"e2_item":"potion_hp","e2_tier":0,"e2_enh":0,"e2_dp":0,"e2_dm":0,"e2_crit":0,"e2_vamp":0,"e2_tag":0,"e2_par":0,"e2_marm":0,"e2_res":0,"e2_hp":0,"e2_bdp":0,"e2_bdm":0,"e2_bpar":0,"e2_bmarm":0,"e2_bhp":0,"e2_bres":0,"e2_bcrit":0,"e2_bvamp":0},minecraft:custom_model_data={"floats":[2050.0f]},minecraft:custom_name='{"text":"Зелье лечения","color":"red","italic":false}',minecraft:lore=['{"text":"Материал • Ресурс","color":"gray","italic":false}','{"text":"","color":"gray","italic":false}'],minecraft:unbreakable={},minecraft:potion_contents={"potion":"minecraft:strong_healing"}] 1
playsound minecraft:entity.experience_orb.pickup master @s ~ ~ ~ 0.6 1.5
