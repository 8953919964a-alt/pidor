execute store result score #bits e2_tmp run scoreboard players get @s e2_recipes
scoreboard players set #bit22 e2_tmp 4194304
scoreboard players operation #bits e2_tmp &= #bit22 e2_tmp
execute unless score #bits e2_tmp matches 4194304 run tellraw @s [{"text":"Сначала изучи рецепт (предмет с элит/боссов).","color":"red"}]
execute unless score #bits e2_tmp matches 4194304 run return 0
execute unless entity @s[hasitem={item=minecraft:blaze_rod,components={"minecraft:custom_data":{e2_item:"staff_t3"}}},count=1..}] run tellraw @s [{"text":"Не хватает: Посох архимага шторма ×1","color":"red"}]
execute unless entity @s[hasitem={item=minecraft:blaze_rod,components={"minecraft:custom_data":{e2_item:"staff_t3"}}},count=1..}] run return 0
execute unless entity @s[hasitem={item=minecraft:echo_shard,components={"minecraft:custom_data":{e2_item:"essence_fallen"}}},count=2..}] run tellraw @s [{"text":"Не хватает: Эссенция падшего ×2","color":"red"}]
execute unless entity @s[hasitem={item=minecraft:echo_shard,components={"minecraft:custom_data":{e2_item:"essence_fallen"}}},count=2..}] run return 0
execute unless entity @s[hasitem={item=minecraft:emerald,components={"minecraft:custom_data":{e2_item:"living_gold"}}},count=3..}] run tellraw @s [{"text":"Не хватает: Живое злато ×3","color":"red"}]
execute unless entity @s[hasitem={item=minecraft:emerald,components={"minecraft:custom_data":{e2_item:"living_gold"}}},count=3..}] run return 0
clear @s minecraft:blaze_rod 1
clear @s minecraft:echo_shard 2
clear @s minecraft:emerald 3
give @s minecraft:blaze_rod{e2_item:"wand_art",e2_tier:5,e2_enh:0,e2_dp:74,e2_dm:0,e2_crit:24,e2_vamp:16,e2_tag:0,e2_par:0,e2_marm:0,e2_res:0,CustomModelData:1016,display:'{"Name":"{\"text\":\"Воля Бездны\",\"color\":\"light_purple\",\"bold\":true}","Lore":["{\"text\":\"Посох • Маг\",\"color\":\"gray\"}","{\"text\":\"Физ. урон: 7.4\",\"color\":\"red\"}","{\"text\":\"Крит: 24%\",\"color\":\"yellow\"}","{\"text\":\"Вампиризм: 16%\",\"color\":\"dark_red\"}"]}',AttributeModifiers:[{AttributeName:"minecraft:attack_damage",Name:"e2_wand_art",Amount:7.4,Operation:0,UUID:[I;-980846770,1233347008,-1512646611,-570008652]},{AttributeName:"minecraft:attack_speed",Name:"e2_wand_art",Amount:-2.40,Operation:0,UUID:[I;1603866147,-939626615,-1472307713,941326837]}]} 1
tellraw @s [{"text":"✔ Создано: Воля Бездны","color":"green"}]
playsound minecraft:entity.item.pickup master @s ~ ~ ~ 0.7 1.2
