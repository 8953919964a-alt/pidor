execute unless entity @s[hasitem={item=minecraft:iron_ingot,nbt={e2_item:"lake_iron"},count=4..}] run tellraw @s [{"text":"Не хватает: Озёрное железо ×4","color":"red"}]
execute unless entity @s[hasitem={item=minecraft:iron_ingot,nbt={e2_item:"lake_iron"},count=4..}] run return 0
execute unless entity @s[hasitem={item=minecraft:glow_berries,nbt={e2_item:"flower_essence"},count=2..}] run tellraw @s [{"text":"Не хватает: Эссенция цветка ×2","color":"red"}]
execute unless entity @s[hasitem={item=minecraft:glow_berries,nbt={e2_item:"flower_essence"},count=2..}] run return 0
clear @s minecraft:iron_ingot 4
clear @s minecraft:glow_berries 2
give @s minecraft:leather_chestplate{e2_item:"chest_t1",e2_tier:1,e2_enh:0,e2_dp:0,e2_dm:0,e2_crit:0,e2_vamp:0,e2_tag:0,e2_par:3,e2_marm:3,e2_res:0,CustomModelData:1018,display:'{"Name":"{\"text\":\"Прибрежный мундир\",\"color\":\"green\",\"bold\":false}","Lore":["{\"text\":\"Броня\",\"color\":\"gray\"}","{\"text\":\"Физ. броня: +3\",\"color\":\"white\"}","{\"text\":\"Маг. броня: +3\",\"color\":\"blue\"}","{\"text\":\"Здоровье: +4\",\"color\":\"green\"}"]}',AttributeModifiers:[{AttributeName:"generic.armor",Name:"e2_chest_t1",Amount:3,Operation:0,UUID:[I;1016025467,46160335,2087996692,1572507330]},{AttributeName:"generic.max_health",Name:"e2_chest_t1",Amount:4,Operation:0,UUID:[I;-1384330046,-359114019,1551416952,262804601]}]} 1
tellraw @s [{"text":"✔ Создано: Прибрежный мундир","color":"green"}]
playsound minecraft:entity.item.pickup master @s ~ ~ ~ 0.7 1.2
