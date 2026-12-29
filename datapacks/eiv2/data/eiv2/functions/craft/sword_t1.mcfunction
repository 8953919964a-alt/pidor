execute unless entity @s[hasitem={item=minecraft:iron_ingot,components={"minecraft:custom_data":{e2_item:"lake_iron"}}},count=4..}] run tellraw @s [{"text":"Не хватает: Озёрное железо ×4","color":"red"}]
execute unless entity @s[hasitem={item=minecraft:iron_ingot,components={"minecraft:custom_data":{e2_item:"lake_iron"}}},count=4..}] run return 0
execute unless entity @s[hasitem={item=minecraft:glow_berries,components={"minecraft:custom_data":{e2_item:"flower_essence"}}},count=2..}] run tellraw @s [{"text":"Не хватает: Эссенция цветка ×2","color":"red"}]
execute unless entity @s[hasitem={item=minecraft:glow_berries,components={"minecraft:custom_data":{e2_item:"flower_essence"}}},count=2..}] run return 0
clear @s minecraft:iron_ingot 4
clear @s minecraft:glow_berries 2
give @s minecraft:iron_sword{e2_item:"sword_t1",e2_tier:1,e2_enh:0,e2_dp:50,e2_dm:0,e2_crit:12,e2_vamp:4,e2_tag:0,e2_par:0,e2_marm:0,e2_res:0,CustomModelData:1000,display:'{"Name":"{\"text\":\"Прибрежный клинок\",\"color\":\"green\",\"bold\":false}","Lore":["{\"text\":\"Меч • Мечник\",\"color\":\"gray\"}","{\"text\":\"Физ. урон: 5\",\"color\":\"red\"}","{\"text\":\"Крит: 12%\",\"color\":\"yellow\"}","{\"text\":\"Вампиризм: 4%\",\"color\":\"dark_red\"}"]}',AttributeModifiers:[{AttributeName:"minecraft:attack_damage",Name:"e2_sword_t1",Amount:5.0,Operation:0,UUID:[I;-297890739,-1192999275,451921246,1572429189]},{AttributeName:"minecraft:attack_speed",Name:"e2_sword_t1",Amount:-2.40,Operation:0,UUID:[I;-608732736,-1044788992,-2121358107,-269306042]}]} 1
tellraw @s [{"text":"✔ Создано: Прибрежный клинок","color":"green"}]
playsound minecraft:entity.item.pickup master @s ~ ~ ~ 0.7 1.2
