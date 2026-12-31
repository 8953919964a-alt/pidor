execute unless score @s e2_money matches 60.. run tellraw @s [{"text":"Не хватает монет.","color":"red"}]
execute unless score @s e2_money matches 60.. run return 0
scoreboard players remove @s e2_money 60
give @s minecraft:nether_star[minecraft:custom_data={"e2_item":"star_s","e2_tier":0,"e2_enh":0,"e2_dp":0,"e2_dm":0,"e2_crit":0,"e2_vamp":0,"e2_tag":0,"e2_par":0,"e2_marm":0,"e2_res":0,"e2_hp":0},minecraft:custom_model_data={"floats":[2048.0f]},minecraft:custom_name='{"text":"Звезда заточки","color":"white","italic":false}',minecraft:lore=['{"text":"Материал • Ресурс","color":"gray","italic":false}','{"text":"","color":"gray","italic":false}','{"text":"Расходник заточки: у кузнеца или ПКМ звездой по оружию.","color":"gray","italic":false}','{"text":"При провале предмет ЛОМАЕТСЯ.","color":"red","italic":false}'],minecraft:unbreakable={}] 1
playsound minecraft:entity.experience_orb.pickup master @s ~ ~ ~ 0.6 1.5
