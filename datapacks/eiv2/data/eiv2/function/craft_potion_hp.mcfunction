execute unless items entity @s container.* minecraft:leather[custom_data~{e2_item:"hide"}] run tellraw @s [{"text":"Не хватает: Шкура зверя ×1","color":"red"}]
execute unless items entity @s container.* minecraft:leather[custom_data~{e2_item:"hide"}] run return 0
execute unless items entity @s container.* minecraft:glow_berries[custom_data~{e2_item:"flower_essence"}] run tellraw @s [{"text":"Не хватает: Эссенция цветка ×1","color":"red"}]
execute unless items entity @s container.* minecraft:glow_berries[custom_data~{e2_item:"flower_essence"}] run return 0
clear @s minecraft:leather 1
clear @s minecraft:glow_berries 1
give @s minecraft:potion[minecraft:custom_data={"e2_item":"potion_hp","e2_tier":0,"e2_enh":0,"e2_dp":0,"e2_dm":0,"e2_crit":0,"e2_vamp":0,"e2_tag":0,"e2_par":0,"e2_marm":0,"e2_res":0,"e2_hp":0,"e2_bdp":0,"e2_bdm":0,"e2_bpar":0,"e2_bmarm":0,"e2_bhp":0,"e2_bres":0,"e2_bcrit":0,"e2_bvamp":0},minecraft:custom_model_data={"floats":[2050.0f]},minecraft:custom_name='{"text":"Зелье лечения","color":"red","italic":false}',minecraft:lore=['{"text":"Материал • Ресурс","color":"gray","italic":false}','{"text":"","color":"gray","italic":false}'],minecraft:unbreakable={},minecraft:potion_contents={"potion":"minecraft:strong_healing"}] 1
tellraw @s [{"text":"✔ Создано: Зелье лечения","color":"green"}]
playsound minecraft:entity.item.pickup master @s ~ ~ ~ 0.7 1.2
