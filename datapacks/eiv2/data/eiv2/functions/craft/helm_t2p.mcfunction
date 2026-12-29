execute store result score #bits e2_tmp run scoreboard players get @s e2_recipes
scoreboard players set #bit7 e2_tmp 128
scoreboard players operation #bits e2_tmp &= #bit7 e2_tmp
execute unless score #bits e2_tmp matches 128 run tellraw @s [{"text":"Сначала изучи рецепт (предмет с элит/боссов).","color":"red"}]
execute unless score #bits e2_tmp matches 128 run return 0
execute unless entity @s[hasitem={item=minecraft:iron_ingot,nbt={e2_item:"lake_iron"},count=5..}] run tellraw @s [{"text":"Не хватает: Озёрное железо ×5","color":"red"}]
execute unless entity @s[hasitem={item=minecraft:iron_ingot,nbt={e2_item:"lake_iron"},count=5..}] run return 0
execute unless entity @s[hasitem={item=minecraft:glow_berries,nbt={e2_item:"flower_essence"},count=2..}] run tellraw @s [{"text":"Не хватает: Эссенция цветка ×2","color":"red"}]
execute unless entity @s[hasitem={item=minecraft:glow_berries,nbt={e2_item:"flower_essence"},count=2..}] run return 0
execute unless entity @s[hasitem={item=minecraft:emerald,nbt={e2_item:"living_gold"},count=1..}] run tellraw @s [{"text":"Не хватает: Живое злато ×1","color":"red"}]
execute unless entity @s[hasitem={item=minecraft:emerald,nbt={e2_item:"living_gold"},count=1..}] run return 0
clear @s minecraft:iron_ingot 5
clear @s minecraft:glow_berries 2
clear @s minecraft:emerald 1
give @s minecraft:iron_helmet{e2_item:"helm_t2p",e2_tier:2,e2_enh:0,e2_dp:0,e2_dm:0,e2_crit:0,e2_vamp:0,e2_tag:0,e2_par:3,e2_marm:0,e2_res:1,CustomModelData:1021,display:'{"Name":"{\"text\":\"Морской армет\",\"color\":\"blue\",\"bold\":false}","Lore":["{\"text\":\"Броня\",\"color\":\"gray\"}","{\"text\":\"Физ. броня: +3\",\"color\":\"white\"}","{\"text\":\"Сопротивление: +1\",\"color\":\"gray\"}","{\"text\":\"Здоровье: +4\",\"color\":\"green\"}"]}',AttributeModifiers:[{AttributeName:"generic.armor",Name:"e2_helm_t2p",Amount:3,Operation:0,UUID:[I;-1878634239,-1293285474,820274416,2115809963]},{AttributeName:"generic.max_health",Name:"e2_helm_t2p",Amount:4,Operation:0,UUID:[I;1466112526,791965627,2035477566,-121107375]}]} 1
tellraw @s [{"text":"✔ Создано: Морской армет","color":"green"}]
playsound minecraft:entity.item.pickup master @s ~ ~ ~ 0.7 1.2
