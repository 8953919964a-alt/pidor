execute unless items entity @s container.* minecraft:iron_ingot[custom_data~{e2_item:"lake_iron"}] run tellraw @s [{"text":"Не хватает: Озёрное железо ×4","color":"red"}]
execute unless items entity @s container.* minecraft:iron_ingot[custom_data~{e2_item:"lake_iron"}] run return 0
execute unless items entity @s container.* minecraft:glow_berries[custom_data~{e2_item:"flower_essence"}] run tellraw @s [{"text":"Не хватает: Эссенция цветка ×2","color":"red"}]
execute unless items entity @s container.* minecraft:glow_berries[custom_data~{e2_item:"flower_essence"}] run return 0
clear @s minecraft:iron_ingot 4
clear @s minecraft:glow_berries 2
give @s minecraft:leather_chestplate[minecraft:custom_data={"e2_item":"chest_t1","e2_tier":1,"e2_enh":0,"e2_dp":0,"e2_dm":0,"e2_crit":0,"e2_vamp":0,"e2_tag":0,"e2_par":3,"e2_marm":3,"e2_res":0,"e2_hp":4,"e2_bdp":0,"e2_bdm":0,"e2_bpar":3,"e2_bmarm":3,"e2_bhp":4,"e2_bres":0,"e2_bcrit":0,"e2_bvamp":0,"e2_gear":1},minecraft:custom_model_data={"floats":[1018.0f]},minecraft:custom_name='{"text":"Прибрежный мундир","color":"green","italic":false}',minecraft:lore=['{"text":"Броня","color":"gray","italic":false}','{"text":"","color":"gray","italic":false}','{"text":"🛡 Физ. броня: +3","color":"white","italic":false}','{"text":"🔮 Маг. броня: +3","color":"blue","italic":false}','{"text":"❤ Здоровье: +4","color":"green","italic":false}'],minecraft:unbreakable={}] 1
tellraw @s [{"text":"✔ Создано: Прибрежный мундир","color":"green"}]
playsound minecraft:entity.item.pickup master @s ~ ~ ~ 0.7 1.2
