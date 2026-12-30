execute unless score @s e2_money matches 250.. run tellraw @s [{"text":"Не хватает монет.","color":"red"}]
execute unless score @s e2_money matches 250.. run return 0
scoreboard players remove @s e2_money 250
give @s minecraft:dragon_head[minecraft:custom_data={"e2_item":"star_b","e2_tier":0,"e2_enh":0,"e2_dp":0,"e2_dm":0,"e2_crit":0,"e2_vamp":0,"e2_tag":0,"e2_par":0,"e2_marm":0,"e2_res":0,"e2_hp":0},minecraft:custom_model_data={"floats":[2049.0f]},minecraft:custom_name='{"text":"Благословенная звезда заточки","color":"aqua","italic":false}',minecraft:lore=['{"text":"Материал • Ресурс","color":"gray","italic":false}','{"text":"","color":"gray","italic":false}'],minecraft:unbreakable={}] 1
playsound minecraft:entity.experience_orb.pickup master @s ~ ~ ~ 0.6 1.5
