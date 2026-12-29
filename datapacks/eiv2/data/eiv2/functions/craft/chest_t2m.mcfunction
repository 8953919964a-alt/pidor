execute store result score #bits e2_tmp run scoreboard players get @s e2_recipes
scoreboard players set #bit12 e2_tmp 4096
scoreboard players operation #bits e2_tmp &= #bit12 e2_tmp
execute unless score #bits e2_tmp matches 4096 run tellraw @s [{"text":"Сначала изучи рецепт (предмет с элит/боссов).","color":"red"}]
execute unless score #bits e2_tmp matches 4096 run return 0
execute unless entity @s[hasitem={item=minecraft:iron_ingot,components={"minecraft:custom_data":{e2_item:"lake_iron"}}},count=6..}] run tellraw @s [{"text":"Не хватает: Озёрное железо ×6","color":"red"}]
execute unless entity @s[hasitem={item=minecraft:iron_ingot,components={"minecraft:custom_data":{e2_item:"lake_iron"}}},count=6..}] run return 0
execute unless entity @s[hasitem={item=minecraft:glow_berries,components={"minecraft:custom_data":{e2_item:"flower_essence"}}},count=3..}] run tellraw @s [{"text":"Не хватает: Эссенция цветка ×3","color":"red"}]
execute unless entity @s[hasitem={item=minecraft:glow_berries,components={"minecraft:custom_data":{e2_item:"flower_essence"}}},count=3..}] run return 0
execute unless entity @s[hasitem={item=minecraft:emerald,components={"minecraft:custom_data":{e2_item:"living_gold"}}},count=2..}] run tellraw @s [{"text":"Не хватает: Живое злато ×2","color":"red"}]
execute unless entity @s[hasitem={item=minecraft:emerald,components={"minecraft:custom_data":{e2_item:"living_gold"}}},count=2..}] run return 0
clear @s minecraft:iron_ingot 6
clear @s minecraft:glow_berries 3
clear @s minecraft:emerald 2
give @s minecraft:golden_chestplate{e2_item:"chest_t2m",e2_tier:2,e2_enh:0,e2_dp:0,e2_dm:0,e2_crit:0,e2_vamp:0,e2_tag:0,e2_par:1,e2_marm:8,e2_res:1,CustomModelData:1026,display:'{"Name":"{\"text\":\"Плащ глубин\",\"color\":\"dark_purple\",\"bold\":false}","Lore":["{\"text\":\"Броня\",\"color\":\"gray\"}","{\"text\":\"Физ. броня: +1\",\"color\":\"white\"}","{\"text\":\"Маг. броня: +8\",\"color\":\"blue\"}","{\"text\":\"Сопротивление: +1\",\"color\":\"gray\"}","{\"text\":\"Здоровье: +8\",\"color\":\"green\"}"]}',AttributeModifiers:[{AttributeName:"minecraft:armor",Name:"e2_chest_t2m",Amount:1,Operation:0,UUID:[I;959572976,-1695587629,-995988738,1404308231]},{AttributeName:"minecraft:max_health",Name:"e2_chest_t2m",Amount:8,Operation:0,UUID:[I;-172461343,-1797663378,-645807449,541100477]}]} 1
tellraw @s [{"text":"✔ Создано: Плащ глубин","color":"green"}]
playsound minecraft:entity.item.pickup master @s ~ ~ ~ 0.7 1.2
