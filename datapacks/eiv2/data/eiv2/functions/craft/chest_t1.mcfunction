execute unless entity @s[hasitem={item=minecraft:iron_ingot,components={"minecraft:custom_data":{e2_item:"lake_iron"}}},count=4..}] run tellraw @s [{"text":"Не хватает: Озёрное железо ×4","color":"red"}]
execute unless entity @s[hasitem={item=minecraft:iron_ingot,components={"minecraft:custom_data":{e2_item:"lake_iron"}}},count=4..}] run return 0
execute unless entity @s[hasitem={item=minecraft:glow_berries,components={"minecraft:custom_data":{e2_item:"flower_essence"}}},count=2..}] run tellraw @s [{"text":"Не хватает: Эссенция цветка ×2","color":"red"}]
execute unless entity @s[hasitem={item=minecraft:glow_berries,components={"minecraft:custom_data":{e2_item:"flower_essence"}}},count=2..}] run return 0
clear @s minecraft:iron_ingot 4
clear @s minecraft:glow_berries 2
give @s minecraft:leather_chestplate{e2_item:"chest_t1",e2_tier:1,e2_enh:0,e2_dp:0,e2_dm:0,e2_crit:0,e2_vamp:0,e2_tag:0,e2_par:3,e2_marm:3,e2_res:0,CustomModelData:1018,display:'{"Name":"{\"text\":\"Прибрежный мундир\",\"color\":\"green\",\"bold\":false}","Lore":["{\"text\":\"Броня\",\"color\":\"gray\"}","{\"text\":\"Физ. броня: +3\",\"color\":\"white\"}","{\"text\":\"Маг. броня: +3\",\"color\":\"blue\"}","{\"text\":\"Здоровье: +4\",\"color\":\"green\"}"]}',AttributeModifiers:[{AttributeName:"minecraft:armor",Name:"e2_chest_t1",Amount:3,Operation:0,UUID:[I;-1089840945,384091534,1350801514,1975957052]},{AttributeName:"minecraft:max_health",Name:"e2_chest_t1",Amount:4,Operation:0,UUID:[I;-63245165,-284892065,-661648097,-885319717]}]} 1
tellraw @s [{"text":"✔ Создано: Прибрежный мундир","color":"green"}]
playsound minecraft:entity.item.pickup master @s ~ ~ ~ 0.7 1.2
