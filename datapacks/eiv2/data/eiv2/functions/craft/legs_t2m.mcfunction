execute store result score #bits e2_tmp run scoreboard players get @s e2_recipes
scoreboard players set #bit13 e2_tmp 8192
scoreboard players operation #bits e2_tmp &= #bit13 e2_tmp
execute unless score #bits e2_tmp matches 8192 run tellraw @s [{"text":"Сначала изучи рецепт (предмет с элит/боссов).","color":"red"}]
execute unless score #bits e2_tmp matches 8192 run return 0
execute unless entity @s[hasitem={item=minecraft:iron_ingot,nbt={e2_item:"lake_iron"},count=5..}] run tellraw @s [{"text":"Не хватает: Озёрное железо ×5","color":"red"}]
execute unless entity @s[hasitem={item=minecraft:iron_ingot,nbt={e2_item:"lake_iron"},count=5..}] run return 0
execute unless entity @s[hasitem={item=minecraft:glow_berries,nbt={e2_item:"flower_essence"},count=2..}] run tellraw @s [{"text":"Не хватает: Эссенция цветка ×2","color":"red"}]
execute unless entity @s[hasitem={item=minecraft:glow_berries,nbt={e2_item:"flower_essence"},count=2..}] run return 0
execute unless entity @s[hasitem={item=minecraft:emerald,nbt={e2_item:"living_gold"},count=1..}] run tellraw @s [{"text":"Не хватает: Живое злато ×1","color":"red"}]
execute unless entity @s[hasitem={item=minecraft:emerald,nbt={e2_item:"living_gold"},count=1..}] run return 0
clear @s minecraft:iron_ingot 5
clear @s minecraft:glow_berries 2
clear @s minecraft:emerald 1
give @s minecraft:golden_leggings{e2_item:"legs_t2m",e2_tier:2,e2_enh:0,e2_dp:0,e2_dm:0,e2_crit:0,e2_vamp:0,e2_tag:0,e2_par:1,e2_marm:6,e2_res:1,CustomModelData:1027,display:'{"Name":"{\"text\":\"Леггинсы глубин\",\"color\":\"dark_purple\",\"bold\":false}","Lore":["{\"text\":\"Броня\",\"color\":\"gray\"}","{\"text\":\"Физ. броня: +1\",\"color\":\"white\"}","{\"text\":\"Маг. броня: +6\",\"color\":\"blue\"}","{\"text\":\"Сопротивление: +1\",\"color\":\"gray\"}","{\"text\":\"Здоровье: +6\",\"color\":\"green\"}"]}',AttributeModifiers:[{AttributeName:"generic.armor",Name:"e2_legs_t2m",Amount:1,Operation:0,UUID:[I;1827700282,1226584108,-545610361,-885898237]},{AttributeName:"generic.max_health",Name:"e2_legs_t2m",Amount:6,Operation:0,UUID:[I;573262911,1976534775,1664988565,-491984780]}]} 1
tellraw @s [{"text":"✔ Создано: Леггинсы глубин","color":"green"}]
playsound minecraft:entity.item.pickup master @s ~ ~ ~ 0.7 1.2
