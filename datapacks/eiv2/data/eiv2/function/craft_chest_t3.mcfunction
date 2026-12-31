execute store result score #bits e2_tmp run scoreboard players get @s e2_recipes
scoreboard players set #bit19 e2_tmp 524288
scoreboard players operation #q e2_tmp = #bits e2_tmp
scoreboard players operation #q e2_tmp /= #bit19 e2_tmp
scoreboard players operation #q e2_tmp %= #c2 e2_tmp
scoreboard players operation #bits e2_tmp = #q e2_tmp
scoreboard players operation #bits e2_tmp *= #bit19 e2_tmp
execute unless score #bits e2_tmp matches 524288 run tellraw @s [{"text":"Сначала изучи рецепт (предмет с элит/боссов).","color":"red"}]
execute unless score #bits e2_tmp matches 524288 run return 0
execute unless items entity @s container.* minecraft:emerald[custom_data~{e2_item:"living_gold"}] run tellraw @s [{"text":"Не хватает: Живое злато ×2","color":"red"}]
execute unless items entity @s container.* minecraft:emerald[custom_data~{e2_item:"living_gold"}] run return 0
execute unless items entity @s container.* minecraft:netherite_ingot[custom_data~{e2_item:"alloy"}] run tellraw @s [{"text":"Не хватает: Штормовой сплав ×1","color":"red"}]
execute unless items entity @s container.* minecraft:netherite_ingot[custom_data~{e2_item:"alloy"}] run return 0
execute unless items entity @s container.* minecraft:glow_berries[custom_data~{e2_item:"flower_essence"}] run tellraw @s [{"text":"Не хватает: Эссенция цветка ×1","color":"red"}]
execute unless items entity @s container.* minecraft:glow_berries[custom_data~{e2_item:"flower_essence"}] run return 0
clear @s minecraft:emerald 2
clear @s minecraft:netherite_ingot 1
clear @s minecraft:glow_berries 1
give @s minecraft:diamond_chestplate[minecraft:custom_data={"e2_item":"chest_t3","e2_tier":3,"e2_enh":0,"e2_dp":0,"e2_dm":0,"e2_crit":0,"e2_vamp":0,"e2_tag":0,"e2_par":9,"e2_marm":5,"e2_res":3,"e2_hp":12,"e2_bdp":0,"e2_bdm":0,"e2_bpar":9,"e2_bmarm":5,"e2_bhp":12,"e2_bres":3,"e2_bcrit":0,"e2_bvamp":0,"e2_gear":1},minecraft:custom_model_data={"floats":[1030.0f]},minecraft:custom_name='{"text":"Доспех рыцаря шторма","color":"gold","italic":false}',minecraft:lore=['{"text":"Броня","color":"gray","italic":false}','{"text":"","color":"gray","italic":false}','{"text":"🛡 Физ. броня: +9","color":"white","italic":false}','{"text":"🔮 Маг. броня: +5","color":"blue","italic":false}','{"text":"✺ Сопротивление: +3","color":"gray","italic":false}','{"text":"❤ Здоровье: +12","color":"green","italic":false}'],minecraft:unbreakable={}] 1
tellraw @s [{"text":"✔ Создано: Доспех рыцаря шторма","color":"green"}]
playsound minecraft:entity.item.pickup master @s ~ ~ ~ 0.7 1.2
