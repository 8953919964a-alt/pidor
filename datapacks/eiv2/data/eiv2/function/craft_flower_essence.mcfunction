execute unless items entity @s container.* minecraft:poppy[custom_data~{e2_item:"bay_flower"}] run tellraw @s [{"text":"Не хватает: Цветок залива ×2","color":"red"}]
execute unless items entity @s container.* minecraft:poppy[custom_data~{e2_item:"bay_flower"}] run return 0
clear @s minecraft:poppy 2
give @s minecraft:glow_berries[minecraft:custom_data={"e2_item":"flower_essence","e2_tier":0,"e2_enh":0,"e2_dp":0,"e2_dm":0,"e2_crit":0,"e2_vamp":0,"e2_tag":0,"e2_par":0,"e2_marm":0,"e2_res":0,"e2_hp":0,"e2_bdp":0,"e2_bdm":0,"e2_bpar":0,"e2_bmarm":0,"e2_bhp":0,"e2_bres":0,"e2_bcrit":0,"e2_bvamp":0},minecraft:custom_model_data={"floats":[2041.0f]},minecraft:custom_name='{"text":"Эссенция цветка","color":"white","italic":false}',minecraft:lore=['{"text":"Материал • Ресурс","color":"gray","italic":false}','{"text":"","color":"gray","italic":false}'],minecraft:unbreakable={}] 1
tellraw @s [{"text":"✔ Создано: Эссенция цветка","color":"green"}]
playsound minecraft:entity.item.pickup master @s ~ ~ ~ 0.7 1.2
