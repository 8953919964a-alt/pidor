execute store result score #bits e2_tmp run scoreboard players get @s e2_recipes
scoreboard players set #bit2 e2_tmp 4
scoreboard players operation #bits e2_tmp &= #bit2 e2_tmp
execute unless score #bits e2_tmp matches 4 run tellraw @s [{"text":"Сначала изучи рецепт (предмет с элит/боссов).","color":"red"}]
execute unless score #bits e2_tmp matches 4 run return 0
execute unless entity @s[hasitem={item=minecraft:iron_ingot,components={"minecraft:custom_data":{e2_item:"lake_iron"}}},count=6..}] run tellraw @s [{"text":"Не хватает: Озёрное железо ×6","color":"red"}]
execute unless entity @s[hasitem={item=minecraft:iron_ingot,components={"minecraft:custom_data":{e2_item:"lake_iron"}}},count=6..}] run return 0
execute unless entity @s[hasitem={item=minecraft:glow_berries,components={"minecraft:custom_data":{e2_item:"flower_essence"}}},count=3..}] run tellraw @s [{"text":"Не хватает: Эссенция цветка ×3","color":"red"}]
execute unless entity @s[hasitem={item=minecraft:glow_berries,components={"minecraft:custom_data":{e2_item:"flower_essence"}}},count=3..}] run return 0
execute unless entity @s[hasitem={item=minecraft:emerald,components={"minecraft:custom_data":{e2_item:"living_gold"}}},count=1..}] run tellraw @s [{"text":"Не хватает: Живое злато ×1","color":"red"}]
execute unless entity @s[hasitem={item=minecraft:emerald,components={"minecraft:custom_data":{e2_item:"living_gold"}}},count=1..}] run return 0
clear @s minecraft:iron_ingot 6
clear @s minecraft:glow_berries 3
clear @s minecraft:emerald 1
give @s minecraft:diamond_sword{e2_item:"sword_t2m",e2_tier:2,e2_enh:0,e2_dp:40,e2_dm:30,e2_crit:10,e2_vamp:12,e2_tag:0,e2_par:0,e2_marm:0,e2_res:0,CustomModelData:1002,display:'{"Name":"{\"text\":\"Двуруч глубин\",\"color\":\"dark_purple\",\"bold\":false}","Lore":["{\"text\":\"Меч • Мечник\",\"color\":\"gray\"}","{\"text\":\"Физ. урон: 4\",\"color\":\"red\"}","{\"text\":\"Маг. урон: 3\",\"color\":\"light_purple\"}","{\"text\":\"Крит: 10%\",\"color\":\"yellow\"}","{\"text\":\"Вампиризм: 12%\",\"color\":\"dark_red\"}"]}',AttributeModifiers:[{AttributeName:"minecraft:attack_damage",Name:"e2_sword_t2m",Amount:4.0,Operation:0,UUID:[I;278868082,2103913341,-178355424,202770856]},{AttributeName:"minecraft:attack_damage",Name:"e2_sword_t2m",Amount:3.0,Operation:0,UUID:[I;278868082,2103913341,-178355424,202770856]},{AttributeName:"minecraft:attack_speed",Name:"e2_sword_t2m",Amount:-2.60,Operation:0,UUID:[I;1221045636,-1632247629,-1080972461,62711227]}]} 1
tellraw @s [{"text":"✔ Создано: Двуруч глубин","color":"green"}]
playsound minecraft:entity.item.pickup master @s ~ ~ ~ 0.7 1.2
