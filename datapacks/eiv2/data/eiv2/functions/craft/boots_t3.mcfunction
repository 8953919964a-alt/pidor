execute store result score #bits e2_tmp run scoreboard players get @s e2_recipes
scoreboard players set #bit21 e2_tmp 2097152
scoreboard players operation #bits e2_tmp &= #bit21 e2_tmp
execute unless score #bits e2_tmp matches 2097152 run tellraw @s [{"text":"Сначала изучи рецепт (предмет с элит/боссов).","color":"red"}]
execute unless score #bits e2_tmp matches 2097152 run return 0
execute unless entity @s[hasitem={item=minecraft:emerald,components={"minecraft:custom_data":{e2_item:"living_gold"}}},count=2..}] run tellraw @s [{"text":"Не хватает: Живое злато ×2","color":"red"}]
execute unless entity @s[hasitem={item=minecraft:emerald,components={"minecraft:custom_data":{e2_item:"living_gold"}}},count=2..}] run return 0
execute unless entity @s[hasitem={item=minecraft:netherite_ingot,components={"minecraft:custom_data":{e2_item:"alloy"}}},count=1..}] run tellraw @s [{"text":"Не хватает: Штормовой сплав ×1","color":"red"}]
execute unless entity @s[hasitem={item=minecraft:netherite_ingot,components={"minecraft:custom_data":{e2_item:"alloy"}}},count=1..}] run return 0
execute unless entity @s[hasitem={item=minecraft:glow_berries,components={"minecraft:custom_data":{e2_item:"flower_essence"}}},count=1..}] run tellraw @s [{"text":"Не хватает: Эссенция цветка ×1","color":"red"}]
execute unless entity @s[hasitem={item=minecraft:glow_berries,components={"minecraft:custom_data":{e2_item:"flower_essence"}}},count=1..}] run return 0
clear @s minecraft:emerald 2
clear @s minecraft:netherite_ingot 1
clear @s minecraft:glow_berries 1
give @s minecraft:diamond_boots{e2_item:"boots_t3",e2_tier:3,e2_enh:0,e2_dp:0,e2_dm:0,e2_crit:0,e2_vamp:0,e2_tag:0,e2_par:3,e2_marm:3,e2_res:2,CustomModelData:1032,display:'{"Name":"{\"text\":\"Ботфорты шторма\",\"color\":\"gold\",\"bold\":false}","Lore":["{\"text\":\"Броня\",\"color\":\"gray\"}","{\"text\":\"Физ. броня: +3\",\"color\":\"white\"}","{\"text\":\"Маг. броня: +3\",\"color\":\"blue\"}","{\"text\":\"Сопротивление: +2\",\"color\":\"gray\"}","{\"text\":\"Здоровье: +5\",\"color\":\"green\"}"]}',AttributeModifiers:[{AttributeName:"minecraft:armor",Name:"e2_boots_t3",Amount:3,Operation:0,UUID:[I;951636810,558045380,834515271,-1608043428]},{AttributeName:"minecraft:max_health",Name:"e2_boots_t3",Amount:5,Operation:0,UUID:[I;-640916747,-495851047,-1050669131,1782980555]}]} 1
tellraw @s [{"text":"✔ Создано: Ботфорты шторма","color":"green"}]
playsound minecraft:entity.item.pickup master @s ~ ~ ~ 0.7 1.2
