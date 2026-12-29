execute unless entity @s[hasitem={item=minecraft:iron_ingot,components={"minecraft:custom_data":{e2_item:"lake_iron"}}},count=4..}] run tellraw @s [{"text":"Не хватает: Озёрное железо ×4","color":"red"}]
execute unless entity @s[hasitem={item=minecraft:iron_ingot,components={"minecraft:custom_data":{e2_item:"lake_iron"}}},count=4..}] run return 0
execute unless entity @s[hasitem={item=minecraft:glow_berries,components={"minecraft:custom_data":{e2_item:"flower_essence"}}},count=2..}] run tellraw @s [{"text":"Не хватает: Эссенция цветка ×2","color":"red"}]
execute unless entity @s[hasitem={item=minecraft:glow_berries,components={"minecraft:custom_data":{e2_item:"flower_essence"}}},count=2..}] run return 0
clear @s minecraft:iron_ingot 4
clear @s minecraft:glow_berries 2
give @s minecraft:iron_sword[minecraft:custom_data={"e2_item":"sword_t1","e2_tier":1,"e2_enh":0,"e2_dp":45,"e2_dm":0,"e2_crit":12,"e2_vamp":4,"e2_tag":0,"e2_par":0,"e2_marm":0,"e2_res":0},minecraft:custom_model_data={"floats":[1000.0f]},minecraft:custom_name={"text":"Прибрежный клинок","color":"green","italic":false},minecraft:lore=[{"text":"Меч • Мечник","color":"gray","italic":false},{"text":"Физ. урон: 4.5","color":"red","italic":false},{"text":"Крит: 12%","color":"yellow","italic":false},{"text":"Вампиризм: 4%","color":"dark_red","italic":false}]] 1
tellraw @s [{"text":"✔ Создано: Прибрежный клинок","color":"green"}]
playsound minecraft:entity.item.pickup master @s ~ ~ ~ 0.7 1.2
