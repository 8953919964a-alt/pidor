execute store result score #bits e2_tmp run scoreboard players get @s e2_recipes
scoreboard players set #bit2 e2_tmp 4
scoreboard players operation #q e2_tmp = #bits e2_tmp
scoreboard players operation #q e2_tmp /= #bit2 e2_tmp
scoreboard players operation #q e2_tmp %= #c2 e2_tmp
scoreboard players operation #bits e2_tmp = #q e2_tmp
scoreboard players operation #bits e2_tmp *= #bit2 e2_tmp
execute unless score #bits e2_tmp matches 4 run tellraw @s [{"text":"Сначала изучи рецепт (предмет с элит/боссов).","color":"red"}]
execute unless score #bits e2_tmp matches 4 run return 0
execute unless items entity @s container.* minecraft:iron_ingot[custom_data~{e2_item:"lake_iron"}] run tellraw @s [{"text":"Не хватает: Озёрное железо ×6","color":"red"}]
execute unless items entity @s container.* minecraft:iron_ingot[custom_data~{e2_item:"lake_iron"}] run return 0
execute unless items entity @s container.* minecraft:glow_berries[custom_data~{e2_item:"flower_essence"}] run tellraw @s [{"text":"Не хватает: Эссенция цветка ×3","color":"red"}]
execute unless items entity @s container.* minecraft:glow_berries[custom_data~{e2_item:"flower_essence"}] run return 0
execute unless items entity @s container.* minecraft:emerald[custom_data~{e2_item:"living_gold"}] run tellraw @s [{"text":"Не хватает: Живое злато ×1","color":"red"}]
execute unless items entity @s container.* minecraft:emerald[custom_data~{e2_item:"living_gold"}] run return 0
clear @s minecraft:iron_ingot 6
clear @s minecraft:glow_berries 3
clear @s minecraft:emerald 1
give @s minecraft:diamond_sword[minecraft:custom_data={"e2_item":"sword_t2m","e2_tier":2,"e2_enh":0,"e2_dp":40,"e2_dm":35,"e2_crit":10,"e2_vamp":12,"e2_tag":0,"e2_par":0,"e2_marm":0,"e2_res":0,"e2_hp":0,"e2_bdp":40,"e2_bdm":35,"e2_bpar":0,"e2_bmarm":0,"e2_bhp":0,"e2_bres":0,"e2_bcrit":10,"e2_bvamp":12,"e2_gear":1},minecraft:custom_model_data={"floats":[1002.0f]},minecraft:custom_name='{"text":"Двуруч глубин","color":"dark_purple","italic":false}',minecraft:lore=['{"text":"Меч • Мечник","color":"gray","italic":false}','{"text":"","color":"gray","italic":false}','{"text":"⚔ Физ. урон: 4","color":"red","italic":false}','{"text":"✦ Маг. урон: 3.5","color":"light_purple","italic":false}','{"text":"💥 Крит: 10%","color":"yellow","italic":false}','{"text":"🩸 Вампиризм: 12%","color":"dark_red","italic":false}'],minecraft:attribute_modifiers=[{"type":"minecraft:attack_damage","amount":3.0f,"operation":"add_value","id":"e2:sword_t2m_atk","slot":"mainhand"},{"type":"minecraft:attack_damage","amount":3.5f,"operation":"add_value","id":"e2:sword_t2m_mag","slot":"mainhand"}],minecraft:unbreakable={}] 1
tellraw @s [{"text":"✔ Создано: Двуруч глубин","color":"green"}]
playsound minecraft:entity.item.pickup master @s ~ ~ ~ 0.7 1.2
