execute unless entity @s[hasitem={item=minecraft:iron_ingot,nbt={e2_item:"lake_iron"},count=2..}] run tellraw @s [{"text":"Не хватает: Озёрное железо ×2","color":"red"}]
execute unless entity @s[hasitem={item=minecraft:iron_ingot,nbt={e2_item:"lake_iron"},count=2..}] run return 0
execute unless entity @s[hasitem={item=minecraft:glow_berries,nbt={e2_item:"flower_essence"},count=1..}] run tellraw @s [{"text":"Не хватает: Эссенция цветка ×1","color":"red"}]
execute unless entity @s[hasitem={item=minecraft:glow_berries,nbt={e2_item:"flower_essence"},count=1..}] run return 0
clear @s minecraft:iron_ingot 2
clear @s minecraft:glow_berries 1
give @s minecraft:leather_helmet{e2_item:"helm_t1",e2_tier:1,e2_enh:0,e2_dp:0,e2_dm:0,e2_crit:0,e2_vamp:0,e2_tag:0,e2_par:1,e2_marm:2,e2_res:0,CustomModelData:1017,display:'{"Name":"{\"text\":\"Прибрежный берет\",\"color\":\"green\",\"bold\":false}","Lore":["{\"text\":\"Броня\",\"color\":\"gray\"}","{\"text\":\"Физ. броня: +1\",\"color\":\"white\"}","{\"text\":\"Маг. броня: +2\",\"color\":\"blue\"}","{\"text\":\"Здоровье: +2\",\"color\":\"green\"}"]}',AttributeModifiers:[{AttributeName:"generic.armor",Name:"e2_helm_t1",Amount:1,Operation:0,UUID:[I;-851761948,1015570447,-1788444433,-773745409]},{AttributeName:"generic.max_health",Name:"e2_helm_t1",Amount:2,Operation:0,UUID:[I;-1245629833,-1058875584,841286642,-2057671627]}]} 1
tellraw @s [{"text":"✔ Создано: Прибрежный берет","color":"green"}]
playsound minecraft:entity.item.pickup master @s ~ ~ ~ 0.7 1.2
