execute unless entity @s[hasitem={item=minecraft:iron_ingot,components={"minecraft:custom_data":{e2_item:"lake_iron"}}},count=2..}] run tellraw @s [{"text":"Не хватает: Озёрное железо ×2","color":"red"}]
execute unless entity @s[hasitem={item=minecraft:iron_ingot,components={"minecraft:custom_data":{e2_item:"lake_iron"}}},count=2..}] run return 0
execute unless entity @s[hasitem={item=minecraft:glow_berries,components={"minecraft:custom_data":{e2_item:"flower_essence"}}},count=1..}] run tellraw @s [{"text":"Не хватает: Эссенция цветка ×1","color":"red"}]
execute unless entity @s[hasitem={item=minecraft:glow_berries,components={"minecraft:custom_data":{e2_item:"flower_essence"}}},count=1..}] run return 0
clear @s minecraft:iron_ingot 2
clear @s minecraft:glow_berries 1
give @s minecraft:leather_helmet{e2_item:"helm_t1",e2_tier:1,e2_enh:0,e2_dp:0,e2_dm:0,e2_crit:0,e2_vamp:0,e2_tag:0,e2_par:1,e2_marm:2,e2_res:0,CustomModelData:1017,display:'{"Name":"{\"text\":\"Прибрежный берет\",\"color\":\"green\",\"bold\":false}","Lore":["{\"text\":\"Броня\",\"color\":\"gray\"}","{\"text\":\"Физ. броня: +1\",\"color\":\"white\"}","{\"text\":\"Маг. броня: +2\",\"color\":\"blue\"}","{\"text\":\"Здоровье: +2\",\"color\":\"green\"}"]}',AttributeModifiers:[{AttributeName:"minecraft:armor",Name:"e2_helm_t1",Amount:1,Operation:0,UUID:[I;1324605654,863457684,-250735888,1034396080]},{AttributeName:"minecraft:max_health",Name:"e2_helm_t1",Amount:2,Operation:0,UUID:[I;-1796094844,1158746558,-1031044917,-2025292371]}]} 1
tellraw @s [{"text":"✔ Создано: Прибрежный берет","color":"green"}]
playsound minecraft:entity.item.pickup master @s ~ ~ ~ 0.7 1.2
