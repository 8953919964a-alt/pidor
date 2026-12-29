execute store result score #bits e2_tmp run scoreboard players get @s e2_recipes
scoreboard players set #bit19 e2_tmp 524288
scoreboard players operation #bits e2_tmp &= #bit19 e2_tmp
execute unless score #bits e2_tmp matches 524288 run tellraw @s [{"text":"Сначала изучи рецепт (предмет с элит/боссов).","color":"red"}]
execute unless score #bits e2_tmp matches 524288 run return 0
execute unless entity @s[hasitem={item=minecraft:emerald,components={"minecraft:custom_data":{e2_item:"living_gold"}}},count=2..}] run tellraw @s [{"text":"Не хватает: Живое злато ×2","color":"red"}]
execute unless entity @s[hasitem={item=minecraft:emerald,components={"minecraft:custom_data":{e2_item:"living_gold"}}},count=2..}] run return 0
execute unless entity @s[hasitem={item=minecraft:netherite_ingot,components={"minecraft:custom_data":{e2_item:"alloy"}}},count=1..}] run tellraw @s [{"text":"Не хватает: Штормовой сплав ×1","color":"red"}]
execute unless entity @s[hasitem={item=minecraft:netherite_ingot,components={"minecraft:custom_data":{e2_item:"alloy"}}},count=1..}] run return 0
execute unless entity @s[hasitem={item=minecraft:glow_berries,components={"minecraft:custom_data":{e2_item:"flower_essence"}}},count=1..}] run tellraw @s [{"text":"Не хватает: Эссенция цветка ×1","color":"red"}]
execute unless entity @s[hasitem={item=minecraft:glow_berries,components={"minecraft:custom_data":{e2_item:"flower_essence"}}},count=1..}] run return 0
clear @s minecraft:emerald 2
clear @s minecraft:netherite_ingot 1
clear @s minecraft:glow_berries 1
give @s minecraft:diamond_chestplate[minecraft:custom_data={"e2_item":"chest_t3","e2_tier":3,"e2_enh":0,"e2_dp":0,"e2_dm":0,"e2_crit":0,"e2_vamp":0,"e2_tag":0,"e2_par":9,"e2_marm":5,"e2_res":3},minecraft:custom_model_data={"floats":[1030.0f]},minecraft:custom_name={"text":"Доспех рыцаря шторма","color":"gold","italic":false},minecraft:lore=[{"text":"Броня","color":"gray","italic":false},{"text":"Физ. броня: +9","color":"white","italic":false},{"text":"Маг. броня: +5","color":"blue","italic":false},{"text":"Сопротивление: +3","color":"gray","italic":false},{"text":"Здоровье: +12","color":"green","italic":false}]] 1
tellraw @s [{"text":"✔ Создано: Доспех рыцаря шторма","color":"green"}]
playsound minecraft:entity.item.pickup master @s ~ ~ ~ 0.7 1.2
