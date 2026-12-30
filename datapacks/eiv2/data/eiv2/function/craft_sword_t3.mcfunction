execute store result score #bits e2_tmp run scoreboard players get @s e2_recipes
scoreboard players set #bit15 e2_tmp 32768
scoreboard players operation #q e2_tmp = #bits e2_tmp
scoreboard players operation #q e2_tmp /= #bit15 e2_tmp
scoreboard players operation #q e2_tmp %= #c2 e2_tmp
scoreboard players operation #bits e2_tmp = #q e2_tmp
scoreboard players operation #bits e2_tmp *= #bit15 e2_tmp
execute unless score #bits e2_tmp matches 32768 run tellraw @s [{"text":"Сначала изучи рецепт (предмет с элит/боссов).","color":"red"}]
execute unless score #bits e2_tmp matches 32768 run return 0
execute unless items entity @s container.* minecraft:emerald[custom_data~{e2_item:"living_gold"}] run tellraw @s [{"text":"Не хватает: Живое злато ×2","color":"red"}]
execute unless items entity @s container.* minecraft:emerald[custom_data~{e2_item:"living_gold"}] run return 0
execute unless items entity @s container.* minecraft:netherite_ingot[custom_data~{e2_item:"alloy"}] run tellraw @s [{"text":"Не хватает: Штормовой сплав ×1","color":"red"}]
execute unless items entity @s container.* minecraft:netherite_ingot[custom_data~{e2_item:"alloy"}] run return 0
execute unless items entity @s container.* minecraft:glow_berries[custom_data~{e2_item:"flower_essence"}] run tellraw @s [{"text":"Не хватает: Эссенция цветка ×2","color":"red"}]
execute unless items entity @s container.* minecraft:glow_berries[custom_data~{e2_item:"flower_essence"}] run return 0
clear @s minecraft:emerald 2
clear @s minecraft:netherite_ingot 1
clear @s minecraft:glow_berries 2
give @s minecraft:netherite_sword[minecraft:custom_data={"e2_item":"sword_t3","e2_tier":3,"e2_enh":0,"e2_dp":80,"e2_dm":0,"e2_crit":14,"e2_vamp":14,"e2_tag":0,"e2_par":0,"e2_marm":0,"e2_res":0},minecraft:custom_model_data={"floats":[1003.0f]},minecraft:custom_name='{"text":"Клеймор шторма","color":"gold","italic":false}',minecraft:lore=['{"text":"Меч • Мечник","color":"gray","italic":false}','{"text":"Физ. урон: 8","color":"red","italic":false}','{"text":"Крит: 14%","color":"yellow","italic":false}','{"text":"Вампиризм: 14%","color":"dark_red","italic":false}'],minecraft:attribute_modifiers=[{"type":"minecraft:attack_damage","amount":8.0f,"operation":"add_value","id":"e2:sword_t3_atk","slot":"mainhand"},{"type":"minecraft:attack_damage","amount":0.0f,"operation":"add_value","id":"e2:sword_t3_mag","slot":"mainhand"},{"type":"minecraft:attack_speed","amount":0.0f,"operation":"add_value","id":"e2:sword_t3_fast","slot":"mainhand"}]] 1
tellraw @s [{"text":"✔ Создано: Клеймор шторма","color":"green"}]
playsound minecraft:entity.item.pickup master @s ~ ~ ~ 0.7 1.2
