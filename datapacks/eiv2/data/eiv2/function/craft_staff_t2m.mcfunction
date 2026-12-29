execute store result score #bits e2_tmp run scoreboard players get @s e2_recipes
scoreboard players set #bit6 e2_tmp 64
scoreboard players operation #bits e2_tmp &= #bit6 e2_tmp
execute unless score #bits e2_tmp matches 64 run tellraw @s [{"text":"Сначала изучи рецепт (предмет с элит/боссов).","color":"red"}]
execute unless score #bits e2_tmp matches 64 run return 0
execute unless entity @s[hasitem={item=minecraft:iron_ingot,components={"minecraft:custom_data":{e2_item:"lake_iron"}}},count=6..}] run tellraw @s [{"text":"Не хватает: Озёрное железо ×6","color":"red"}]
execute unless entity @s[hasitem={item=minecraft:iron_ingot,components={"minecraft:custom_data":{e2_item:"lake_iron"}}},count=6..}] run return 0
execute unless entity @s[hasitem={item=minecraft:glow_berries,components={"minecraft:custom_data":{e2_item:"flower_essence"}}},count=3..}] run tellraw @s [{"text":"Не хватает: Эссенция цветка ×3","color":"red"}]
execute unless entity @s[hasitem={item=minecraft:glow_berries,components={"minecraft:custom_data":{e2_item:"flower_essence"}}},count=3..}] run return 0
execute unless entity @s[hasitem={item=minecraft:emerald,components={"minecraft:custom_data":{e2_item:"living_gold"}}},count=1..}] run tellraw @s [{"text":"Не хватает: Живое злато ×1","color":"red"}]
execute unless entity @s[hasitem={item=minecraft:emerald,components={"minecraft:custom_data":{e2_item:"living_gold"}}},count=1..}] run return 0
clear @s minecraft:iron_ingot 6
clear @s minecraft:glow_berries 3
clear @s minecraft:emerald 1
give @s minecraft:blaze_rod[minecraft:custom_data={"e2_item":"staff_t2m","e2_tier":2,"e2_enh":0,"e2_dp":0,"e2_dm":62,"e2_crit":20,"e2_vamp":6,"e2_tag":0,"e2_par":0,"e2_marm":0,"e2_res":0},minecraft:custom_model_data={"floats":[1014.0f]},minecraft:custom_name={"text":"Великий посох глубин","color":"dark_purple","italic":false},minecraft:lore=[{"text":"Посох • Маг","color":"gray","italic":false},{"text":"Маг. урон: 6.2","color":"light_purple","italic":false},{"text":"Крит: 20%","color":"yellow","italic":false},{"text":"Вампиризм: 6%","color":"dark_red","italic":false}]] 1
tellraw @s [{"text":"✔ Создано: Великий посох глубин","color":"green"}]
playsound minecraft:entity.item.pickup master @s ~ ~ ~ 0.7 1.2
