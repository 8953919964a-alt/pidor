execute unless entity @s[hasitem={item=minecraft:iron_ingot,nbt={e2_item:"lake_iron"},count=3..}] run tellraw @s [{"text":"Не хватает: Озёрное железо ×3","color":"red"}]
execute unless entity @s[hasitem={item=minecraft:iron_ingot,nbt={e2_item:"lake_iron"},count=3..}] run return 0
execute unless entity @s[hasitem={item=minecraft:glow_berries,nbt={e2_item:"flower_essence"},count=2..}] run tellraw @s [{"text":"Не хватает: Эссенция цветка ×2","color":"red"}]
execute unless entity @s[hasitem={item=minecraft:glow_berries,nbt={e2_item:"flower_essence"},count=2..}] run return 0
clear @s minecraft:iron_ingot 3
clear @s minecraft:glow_berries 2
give @s minecraft:leather_leggings{e2_item:"legs_t1",e2_tier:1,e2_enh:0,e2_dp:0,e2_dm:0,e2_crit:0,e2_vamp:0,e2_tag:0,e2_par:2,e2_marm:3,e2_res:0,CustomModelData:1019,display:'{"Name":"{\"text\":\"Прибрежные поножи\",\"color\":\"green\",\"bold\":false}","Lore":["{\"text\":\"Броня\",\"color\":\"gray\"}","{\"text\":\"Физ. броня: +2\",\"color\":\"white\"}","{\"text\":\"Маг. броня: +3\",\"color\":\"blue\"}","{\"text\":\"Здоровье: +3\",\"color\":\"green\"}"]}',AttributeModifiers:[{AttributeName:"generic.armor",Name:"e2_legs_t1",Amount:2,Operation:0,UUID:[I;-2018196421,1687565072,-1012196932,-469988088]},{AttributeName:"generic.max_health",Name:"e2_legs_t1",Amount:3,Operation:0,UUID:[I;1057973157,-1588530497,70426329,-613974374]}]} 1
tellraw @s [{"text":"✔ Создано: Прибрежные поножи","color":"green"}]
playsound minecraft:entity.item.pickup master @s ~ ~ ~ 0.7 1.2
