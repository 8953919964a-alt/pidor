execute store result score #bits e2_tmp run scoreboard players get @s e2_recipes
scoreboard players set #bit20 e2_tmp 1048576
scoreboard players operation #bits e2_tmp &= #bit20 e2_tmp
execute unless score #bits e2_tmp matches 1048576 run tellraw @s [{"text":"Сначала изучи рецепт (предмет с элит/боссов).","color":"red"}]
execute unless score #bits e2_tmp matches 1048576 run return 0
execute unless entity @s[hasitem={item=minecraft:emerald,components={"minecraft:custom_data":{e2_item:"living_gold"}}},count=2..}] run tellraw @s [{"text":"Не хватает: Живое злато ×2","color":"red"}]
execute unless entity @s[hasitem={item=minecraft:emerald,components={"minecraft:custom_data":{e2_item:"living_gold"}}},count=2..}] run return 0
execute unless entity @s[hasitem={item=minecraft:netherite_ingot,components={"minecraft:custom_data":{e2_item:"alloy"}}},count=1..}] run tellraw @s [{"text":"Не хватает: Штормовой сплав ×1","color":"red"}]
execute unless entity @s[hasitem={item=minecraft:netherite_ingot,components={"minecraft:custom_data":{e2_item:"alloy"}}},count=1..}] run return 0
execute unless entity @s[hasitem={item=minecraft:glow_berries,components={"minecraft:custom_data":{e2_item:"flower_essence"}}},count=1..}] run tellraw @s [{"text":"Не хватает: Эссенция цветка ×1","color":"red"}]
execute unless entity @s[hasitem={item=minecraft:glow_berries,components={"minecraft:custom_data":{e2_item:"flower_essence"}}},count=1..}] run return 0
clear @s minecraft:emerald 2
clear @s minecraft:netherite_ingot 1
clear @s minecraft:glow_berries 1
give @s minecraft:diamond_leggings{e2_item:"legs_t3",e2_tier:3,e2_enh:0,e2_dp:0,e2_dm:0,e2_crit:0,e2_vamp:0,e2_tag:0,e2_par:7,e2_marm:4,e2_res:2,CustomModelData:1031,display:'{"Name":"{\"text\":\"Поножи шторма\",\"color\":\"gold\",\"bold\":false}","Lore":["{\"text\":\"Броня\",\"color\":\"gray\"}","{\"text\":\"Физ. броня: +7\",\"color\":\"white\"}","{\"text\":\"Маг. броня: +4\",\"color\":\"blue\"}","{\"text\":\"Сопротивление: +2\",\"color\":\"gray\"}","{\"text\":\"Здоровье: +9\",\"color\":\"green\"}"]}',AttributeModifiers:[{AttributeName:"minecraft:armor",Name:"e2_legs_t3",Amount:7,Operation:0,UUID:[I;1045572571,379802316,-901012604,1677278790]},{AttributeName:"minecraft:max_health",Name:"e2_legs_t3",Amount:9,Operation:0,UUID:[I;1774858945,-1771053897,-1542233696,429324829]}]} 1
tellraw @s [{"text":"✔ Создано: Поножи шторма","color":"green"}]
playsound minecraft:entity.item.pickup master @s ~ ~ ~ 0.7 1.2
