execute store result score #bits e2_tmp run scoreboard players get @s e2_recipes
scoreboard players set #bit8 e2_tmp 256
scoreboard players operation #q e2_tmp = #bits e2_tmp
scoreboard players operation #q e2_tmp /= #bit8 e2_tmp
scoreboard players operation #q e2_tmp %= #c2 e2_tmp
scoreboard players operation #bits e2_tmp = #q e2_tmp
scoreboard players operation #bits e2_tmp *= #bit8 e2_tmp
execute unless score #bits e2_tmp matches 256 run tellraw @s [{"text":"Сначала изучи рецепт (предмет с элит/боссов).","color":"red"}]
execute unless score #bits e2_tmp matches 256 run return 0
execute unless items entity @s container.* minecraft:iron_ingot[custom_data~{e2_item:"lake_iron"}] run tellraw @s [{"text":"Не хватает: Озёрное железо ×6","color":"red"}]
execute unless items entity @s container.* minecraft:iron_ingot[custom_data~{e2_item:"lake_iron"}] run return 0
execute unless items entity @s container.* minecraft:glow_berries[custom_data~{e2_item:"flower_essence"}] run tellraw @s [{"text":"Не хватает: Эссенция цветка ×3","color":"red"}]
execute unless items entity @s container.* minecraft:glow_berries[custom_data~{e2_item:"flower_essence"}] run return 0
execute unless items entity @s container.* minecraft:emerald[custom_data~{e2_item:"living_gold"}] run tellraw @s [{"text":"Не хватает: Живое злато ×2","color":"red"}]
execute unless items entity @s container.* minecraft:emerald[custom_data~{e2_item:"living_gold"}] run return 0
clear @s minecraft:iron_ingot 6
clear @s minecraft:glow_berries 3
clear @s minecraft:emerald 2
give @s minecraft:iron_chestplate[minecraft:custom_data={"e2_item":"chest_t2p","e2_tier":2,"e2_enh":0,"e2_dp":0,"e2_dm":0,"e2_crit":0,"e2_vamp":0,"e2_tag":0,"e2_par":8,"e2_marm":1,"e2_res":2,"e2_hp":8,"e2_bdp":0,"e2_bdm":0,"e2_bpar":8,"e2_bmarm":1,"e2_bhp":8,"e2_bres":2,"e2_bcrit":0,"e2_bvamp":0,"e2_gear":1},minecraft:custom_model_data={"floats":[1022.0f]},minecraft:custom_name='{"text":"Морская кираса","color":"blue","italic":false}',minecraft:lore=['{"text":"Броня","color":"gray","italic":false}','{"text":"","color":"gray","italic":false}','{"text":"🛡 Физ. броня: +8","color":"white","italic":false}','{"text":"🔮 Маг. броня: +1","color":"blue","italic":false}','{"text":"✺ Сопротивление: +2","color":"gray","italic":false}','{"text":"❤ Здоровье: +8","color":"green","italic":false}'],minecraft:unbreakable={}] 1
tellraw @s [{"text":"✔ Создано: Морская кираса","color":"green"}]
playsound minecraft:entity.item.pickup master @s ~ ~ ~ 0.7 1.2
