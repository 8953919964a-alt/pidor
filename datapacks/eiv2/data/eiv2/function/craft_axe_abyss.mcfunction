execute store result score #bits e2_tmp run scoreboard players get @s e2_recipes
scoreboard players set #bit23 e2_tmp 8388608
scoreboard players operation #q e2_tmp = #bits e2_tmp
scoreboard players operation #q e2_tmp /= #bit23 e2_tmp
scoreboard players operation #q e2_tmp %= #c2 e2_tmp
scoreboard players operation #bits e2_tmp = #q e2_tmp
scoreboard players operation #bits e2_tmp *= #bit23 e2_tmp
execute unless score #bits e2_tmp matches 8388608 run tellraw @s [{"text":"Сначала изучи рецепт (предмет с элит/боссов).","color":"red"}]
execute unless score #bits e2_tmp matches 8388608 run return 0
execute unless items entity @s container.* minecraft:netherite_axe[custom_data~{e2_item:"axe_t3"}] run tellraw @s [{"text":"Не хватает: Секира шторма ×1","color":"red"}]
execute unless items entity @s container.* minecraft:netherite_axe[custom_data~{e2_item:"axe_t3"}] run return 0
execute unless items entity @s container.* minecraft:netherite_ingot[custom_data~{e2_item:"alloy"}] run tellraw @s [{"text":"Не хватает: Штормовой сплав ×2","color":"red"}]
execute unless items entity @s container.* minecraft:netherite_ingot[custom_data~{e2_item:"alloy"}] run return 0
execute unless items entity @s container.* minecraft:emerald[custom_data~{e2_item:"living_gold"}] run tellraw @s [{"text":"Не хватает: Живое злато ×2","color":"red"}]
execute unless items entity @s container.* minecraft:emerald[custom_data~{e2_item:"living_gold"}] run return 0
execute unless items entity @s container.* minecraft:blaze_powder[custom_data~{e2_item:"ember"}] run tellraw @s [{"text":"Не хватает: Тлеющий уголёк ×2","color":"red"}]
execute unless items entity @s container.* minecraft:blaze_powder[custom_data~{e2_item:"ember"}] run return 0
clear @s minecraft:netherite_axe 1
clear @s minecraft:netherite_ingot 2
clear @s minecraft:emerald 2
clear @s minecraft:blaze_powder 2
give @s minecraft:netherite_axe[minecraft:custom_data={"e2_item":"axe_abyss","e2_tier":4,"e2_enh":0,"e2_dp":102,"e2_dm":0,"e2_crit":12,"e2_vamp":20,"e2_tag":0,"e2_par":0,"e2_marm":0,"e2_res":0,"e2_hp":0,"e2_bdp":102,"e2_bdm":0,"e2_bpar":0,"e2_bmarm":0,"e2_bhp":0,"e2_bres":0,"e2_bcrit":12,"e2_bvamp":20,"e2_gear":1},minecraft:custom_model_data={"floats":[2081.0f]},minecraft:custom_name='{"text":"Секира Бездны","color":"light_purple","italic":false}',minecraft:lore=['{"text":"Топор • Танк","color":"gray","italic":false}','{"text":"","color":"gray","italic":false}','{"text":"⚔ Физ. урон: 10.2","color":"red","italic":false}','{"text":"💥 Крит: 12%","color":"yellow","italic":false}','{"text":"🩸 Вампиризм: 20%","color":"dark_red","italic":false}'],minecraft:attribute_modifiers=[{"type":"minecraft:attack_damage","amount":9.2f,"operation":"add_value","id":"e2:axe_abyss_atk","slot":"mainhand"},{"type":"minecraft:attack_damage","amount":0.0f,"operation":"add_value","id":"e2:axe_abyss_mag","slot":"mainhand"}],minecraft:unbreakable={}] 1
tellraw @s [{"text":"✔ Создано: Секира Бездны","color":"green"}]
playsound minecraft:entity.item.pickup master @s ~ ~ ~ 0.7 1.2
