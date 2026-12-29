execute unless entity @s[hasitem={item=minecraft:iron_ingot,nbt={e2_item:"lake_iron"},count=2..}] run tellraw @s [{"text":"Не хватает: Озёрное железо ×2","color":"red"}]
execute unless entity @s[hasitem={item=minecraft:iron_ingot,nbt={e2_item:"lake_iron"},count=2..}] run return 0
execute unless entity @s[hasitem={item=minecraft:glow_berries,nbt={e2_item:"flower_essence"},count=2..}] run tellraw @s [{"text":"Не хватает: Эссенция цветка ×2","color":"red"}]
execute unless entity @s[hasitem={item=minecraft:glow_berries,nbt={e2_item:"flower_essence"},count=2..}] run return 0
clear @s minecraft:iron_ingot 2
clear @s minecraft:glow_berries 2
give @s minecraft:blaze_rod{e2_item:"wand_t1",e2_tier:1,e2_enh:0,e2_dp:42,e2_dm:0,e2_crit:10,e2_vamp:4,e2_tag:0,e2_par:0,e2_marm:0,e2_res:0,CustomModelData:1012,display:'{"Name":"{\"text\":\"Прибрежная палочка\",\"color\":\"green\",\"bold\":false}","Lore":["{\"text\":\"Посох • Маг\",\"color\":\"gray\"}","{\"text\":\"Физ. урон: 4.2\",\"color\":\"red\"}","{\"text\":\"Крит: 10%\",\"color\":\"yellow\"}","{\"text\":\"Вампиризм: 4%\",\"color\":\"dark_red\"}"]}',AttributeModifiers:[{AttributeName:"generic.attack_damage",Name:"e2_wand_t1",Amount:4.2,Operation:0,UUID:[I;335980864,1431363995,-654891451,-9856874]},{AttributeName:"generic.attack_speed",Name:"e2_wand_t1",Amount:-2.40,Operation:0,UUID:[I;442148330,-556246841,1132013338,1675663248]}]} 1
tellraw @s [{"text":"✔ Создано: Прибрежная палочка","color":"green"}]
playsound minecraft:entity.item.pickup master @s ~ ~ ~ 0.7 1.2
