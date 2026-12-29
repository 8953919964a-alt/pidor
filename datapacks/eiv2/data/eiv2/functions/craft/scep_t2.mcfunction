execute store result score #bits e2_tmp run scoreboard players get @s e2_recipes
scoreboard players set #bit5 e2_tmp 32
scoreboard players operation #bits e2_tmp &= #bit5 e2_tmp
execute unless score #bits e2_tmp matches 32 run tellraw @s [{"text":"Сначала изучи рецепт (предмет с элит/боссов).","color":"red"}]
execute unless score #bits e2_tmp matches 32 run return 0
execute unless entity @s[hasitem={item=minecraft:iron_ingot,components={"minecraft:custom_data":{e2_item:"lake_iron"}}},count=6..}] run tellraw @s [{"text":"Не хватает: Озёрное железо ×6","color":"red"}]
execute unless entity @s[hasitem={item=minecraft:iron_ingot,components={"minecraft:custom_data":{e2_item:"lake_iron"}}},count=6..}] run return 0
execute unless entity @s[hasitem={item=minecraft:glow_berries,components={"minecraft:custom_data":{e2_item:"flower_essence"}}},count=3..}] run tellraw @s [{"text":"Не хватает: Эссенция цветка ×3","color":"red"}]
execute unless entity @s[hasitem={item=minecraft:glow_berries,components={"minecraft:custom_data":{e2_item:"flower_essence"}}},count=3..}] run return 0
execute unless entity @s[hasitem={item=minecraft:emerald,components={"minecraft:custom_data":{e2_item:"living_gold"}}},count=1..}] run tellraw @s [{"text":"Не хватает: Живое злато ×1","color":"red"}]
execute unless entity @s[hasitem={item=minecraft:emerald,components={"minecraft:custom_data":{e2_item:"living_gold"}}},count=1..}] run return 0
clear @s minecraft:iron_ingot 6
clear @s minecraft:glow_berries 3
clear @s minecraft:emerald 1
give @s minecraft:iron_hoe{e2_item:"scep_t2",e2_tier:2,e2_enh:0,e2_dp:48,e2_dm:0,e2_crit:20,e2_vamp:5,e2_tag:10,e2_par:0,e2_marm:0,e2_res:0,CustomModelData:1013,display:'{"Name":"{\"text\":\"Скипетр стража\",\"color\":\"blue\",\"bold\":false}","Lore":["{\"text\":\"Посох • Маг\",\"color\":\"gray\"}","{\"text\":\"Физ. урон: 4.8\",\"color\":\"red\"}","{\"text\":\"Крит: 20%\",\"color\":\"yellow\"}","{\"text\":\"Вампиризм: 5%\",\"color\":\"dark_red\"}","{\"text\":\"Метка: 10%\",\"color\":\"aqua\"}"]}',AttributeModifiers:[{AttributeName:"minecraft:attack_damage",Name:"e2_scep_t2",Amount:4.8,Operation:0,UUID:[I;-899395262,-1457080790,1505718304,1754683480]},{AttributeName:"minecraft:attack_speed",Name:"e2_scep_t2",Amount:-2.80,Operation:0,UUID:[I;-76039619,20611503,-822934157,-1410829098]}]} 1
tellraw @s [{"text":"✔ Создано: Скипетр стража","color":"green"}]
playsound minecraft:entity.item.pickup master @s ~ ~ ~ 0.7 1.2
