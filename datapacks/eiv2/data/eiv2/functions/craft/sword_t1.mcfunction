execute unless entity @s[hasitem={item=minecraft:iron_ingot,nbt={e2_item:"lake_iron"},count=4..}] run tellraw @s [{"text":"Не хватает: Озёрное железо ×4","color":"red"}]
execute unless entity @s[hasitem={item=minecraft:iron_ingot,nbt={e2_item:"lake_iron"},count=4..}] run return 0
execute unless entity @s[hasitem={item=minecraft:glow_berries,nbt={e2_item:"flower_essence"},count=2..}] run tellraw @s [{"text":"Не хватает: Эссенция цветка ×2","color":"red"}]
execute unless entity @s[hasitem={item=minecraft:glow_berries,nbt={e2_item:"flower_essence"},count=2..}] run return 0
clear @s minecraft:iron_ingot 4
clear @s minecraft:glow_berries 2
give @s minecraft:iron_sword{e2_item:"sword_t1",e2_tier:1,e2_enh:0,e2_dp:50,e2_dm:0,e2_crit:12,e2_vamp:4,e2_tag:0,e2_par:0,e2_marm:0,e2_res:0,CustomModelData:1000,display:'{"Name":"{\"text\":\"Прибрежный клинок\",\"color\":\"green\",\"bold\":false}","Lore":["{\"text\":\"Меч • Мечник\",\"color\":\"gray\"}","{\"text\":\"Физ. урон: 5\",\"color\":\"red\"}","{\"text\":\"Крит: 12%\",\"color\":\"yellow\"}","{\"text\":\"Вампиризм: 4%\",\"color\":\"dark_red\"}"]}',AttributeModifiers:[{AttributeName:"generic.attack_damage",Name:"e2_sword_t1",Amount:5.0,Operation:0,UUID:[I;-500735173,-140555344,1157487996,-440005702]},{AttributeName:"generic.attack_speed",Name:"e2_sword_t1",Amount:-2.40,Operation:0,UUID:[I;1434883016,-1014624452,186697865,468950649]}]} 1
tellraw @s [{"text":"✔ Создано: Прибрежный клинок","color":"green"}]
playsound minecraft:entity.item.pickup master @s ~ ~ ~ 0.7 1.2
