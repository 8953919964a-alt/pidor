execute unless entity @s[hasitem={item=minecraft:iron_ingot,nbt={e2_item:"lake_iron"},count=4..}] run tellraw @s [{"text":"Не хватает: Озёрное железо ×4","color":"red"}]
execute unless entity @s[hasitem={item=minecraft:iron_ingot,nbt={e2_item:"lake_iron"},count=4..}] run return 0
execute unless entity @s[hasitem={item=minecraft:glow_berries,nbt={e2_item:"flower_essence"},count=2..}] run tellraw @s [{"text":"Не хватает: Эссенция цветка ×2","color":"red"}]
execute unless entity @s[hasitem={item=minecraft:glow_berries,nbt={e2_item:"flower_essence"},count=2..}] run return 0
clear @s minecraft:iron_ingot 4
clear @s minecraft:glow_berries 2
give @s minecraft:iron_axe{e2_item:"axe_t1",e2_tier:1,e2_enh:0,e2_dp:60,e2_dm:0,e2_crit:8,e2_vamp:6,e2_tag:0,e2_par:0,e2_marm:0,e2_res:0,CustomModelData:1006,display:'{"Name":"{\"text\":\"Прибрежный тесак\",\"color\":\"green\",\"bold\":false}","Lore":["{\"text\":\"Топор • Танк\",\"color\":\"gray\"}","{\"text\":\"Физ. урон: 6\",\"color\":\"red\"}","{\"text\":\"Крит: 8%\",\"color\":\"yellow\"}","{\"text\":\"Вампиризм: 6%\",\"color\":\"dark_red\"}"]}',AttributeModifiers:[{AttributeName:"generic.attack_damage",Name:"e2_axe_t1",Amount:6.0,Operation:0,UUID:[I;-990585397,616946908,967453779,1578308955]},{AttributeName:"generic.attack_speed",Name:"e2_axe_t1",Amount:-3.00,Operation:0,UUID:[I;750347685,32913994,947054601,-1365429140]}]} 1
tellraw @s [{"text":"✔ Создано: Прибрежный тесак","color":"green"}]
playsound minecraft:entity.item.pickup master @s ~ ~ ~ 0.7 1.2
