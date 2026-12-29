execute store result score #bits e2_tmp run scoreboard players get @s e2_recipes
scoreboard players set #bit17 e2_tmp 131072
scoreboard players operation #bits e2_tmp &= #bit17 e2_tmp
execute unless score #bits e2_tmp matches 131072 run tellraw @s [{"text":"Сначала изучи рецепт (предмет с элит/боссов).","color":"red"}]
execute unless score #bits e2_tmp matches 131072 run return 0
execute unless entity @s[hasitem={item=minecraft:emerald,components={"minecraft:custom_data":{e2_item:"living_gold"}}},count=2..}] run tellraw @s [{"text":"Не хватает: Живое злато ×2","color":"red"}]
execute unless entity @s[hasitem={item=minecraft:emerald,components={"minecraft:custom_data":{e2_item:"living_gold"}}},count=2..}] run return 0
execute unless entity @s[hasitem={item=minecraft:netherite_ingot,components={"minecraft:custom_data":{e2_item:"alloy"}}},count=1..}] run tellraw @s [{"text":"Не хватает: Штормовой сплав ×1","color":"red"}]
execute unless entity @s[hasitem={item=minecraft:netherite_ingot,components={"minecraft:custom_data":{e2_item:"alloy"}}},count=1..}] run return 0
execute unless entity @s[hasitem={item=minecraft:glow_berries,components={"minecraft:custom_data":{e2_item:"flower_essence"}}},count=2..}] run tellraw @s [{"text":"Не хватает: Эссенция цветка ×2","color":"red"}]
execute unless entity @s[hasitem={item=minecraft:glow_berries,components={"minecraft:custom_data":{e2_item:"flower_essence"}}},count=2..}] run return 0
clear @s minecraft:emerald 2
clear @s minecraft:netherite_ingot 1
clear @s minecraft:glow_berries 2
give @s minecraft:blaze_rod{e2_item:"staff_t3",e2_tier:3,e2_enh:0,e2_dp:0,e2_dm:72,e2_crit:12,e2_vamp:14,e2_tag:0,e2_par:0,e2_marm:0,e2_res:0,CustomModelData:1015,display:'{"Name":"{\"text\":\"Посох архимага шторма\",\"color\":\"gold\",\"bold\":false}","Lore":["{\"text\":\"Посох • Маг\",\"color\":\"gray\"}","{\"text\":\"Маг. урон: 7.2\",\"color\":\"light_purple\"}","{\"text\":\"Крит: 12%\",\"color\":\"yellow\"}","{\"text\":\"Вампиризм: 14%\",\"color\":\"dark_red\"}"]}',AttributeModifiers:[{AttributeName:"minecraft:attack_damage",Name:"e2_staff_t3",Amount:7.2,Operation:0,UUID:[I;-577586642,670666467,-332316389,269215042]},{AttributeName:"minecraft:attack_speed",Name:"e2_staff_t3",Amount:-2.40,Operation:0,UUID:[I;1846453831,1400658047,204091587,-949184934]}]} 1
tellraw @s [{"text":"✔ Создано: Посох архимага шторма","color":"green"}]
playsound minecraft:entity.item.pickup master @s ~ ~ ~ 0.7 1.2
