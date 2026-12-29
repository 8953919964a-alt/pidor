execute unless entity @s[hasitem={item=minecraft:iron_ingot,components={"minecraft:custom_data":{e2_item:"lake_iron"}}},count=3..}] run tellraw @s [{"text":"Не хватает: Озёрное железо ×3","color":"red"}]
execute unless entity @s[hasitem={item=minecraft:iron_ingot,components={"minecraft:custom_data":{e2_item:"lake_iron"}}},count=3..}] run return 0
execute unless entity @s[hasitem={item=minecraft:glow_berries,components={"minecraft:custom_data":{e2_item:"flower_essence"}}},count=2..}] run tellraw @s [{"text":"Не хватает: Эссенция цветка ×2","color":"red"}]
execute unless entity @s[hasitem={item=minecraft:glow_berries,components={"minecraft:custom_data":{e2_item:"flower_essence"}}},count=2..}] run return 0
clear @s minecraft:iron_ingot 3
clear @s minecraft:glow_berries 2
give @s minecraft:leather_leggings[minecraft:custom_data={"e2_item":"legs_t1","e2_tier":1,"e2_enh":0,"e2_dp":0,"e2_dm":0,"e2_crit":0,"e2_vamp":0,"e2_tag":0,"e2_par":2,"e2_marm":3,"e2_res":0},minecraft:custom_model_data={"floats":[1019.0f]},minecraft:custom_name={"text":"Прибрежные поножи","color":"green","italic":false},minecraft:lore=[{"text":"Броня","color":"gray","italic":false},{"text":"Физ. броня: +2","color":"white","italic":false},{"text":"Маг. броня: +3","color":"blue","italic":false},{"text":"Здоровье: +3","color":"green","italic":false}]] 1
tellraw @s [{"text":"✔ Создано: Прибрежные поножи","color":"green"}]
playsound minecraft:entity.item.pickup master @s ~ ~ ~ 0.7 1.2
