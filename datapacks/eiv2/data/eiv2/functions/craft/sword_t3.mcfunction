execute store result score #bits e2_tmp run scoreboard players get @s e2_recipes
scoreboard players set #bit15 e2_tmp 32768
scoreboard players operation #bits e2_tmp &= #bit15 e2_tmp
execute unless score #bits e2_tmp matches 32768 run tellraw @s [{"text":"Сначала изучи рецепт (предмет с элит/боссов).","color":"red"}]
execute unless score #bits e2_tmp matches 32768 run return 0
execute unless entity @s[hasitem={item=minecraft:emerald,components={"minecraft:custom_data":{e2_item:"living_gold"}}},count=2..}] run tellraw @s [{"text":"Не хватает: Живое злато ×2","color":"red"}]
execute unless entity @s[hasitem={item=minecraft:emerald,components={"minecraft:custom_data":{e2_item:"living_gold"}}},count=2..}] run return 0
execute unless entity @s[hasitem={item=minecraft:netherite_ingot,components={"minecraft:custom_data":{e2_item:"alloy"}}},count=1..}] run tellraw @s [{"text":"Не хватает: Штормовой сплав ×1","color":"red"}]
execute unless entity @s[hasitem={item=minecraft:netherite_ingot,components={"minecraft:custom_data":{e2_item:"alloy"}}},count=1..}] run return 0
execute unless entity @s[hasitem={item=minecraft:glow_berries,components={"minecraft:custom_data":{e2_item:"flower_essence"}}},count=2..}] run tellraw @s [{"text":"Не хватает: Эссенция цветка ×2","color":"red"}]
execute unless entity @s[hasitem={item=minecraft:glow_berries,components={"minecraft:custom_data":{e2_item:"flower_essence"}}},count=2..}] run return 0
clear @s minecraft:emerald 2
clear @s minecraft:netherite_ingot 1
clear @s minecraft:glow_berries 2
give @s minecraft:netherite_sword{e2_item:"sword_t3",e2_tier:3,e2_enh:0,e2_dp:72,e2_dm:0,e2_crit:14,e2_vamp:14,e2_tag:0,e2_par:0,e2_marm:0,e2_res:0,CustomModelData:1003,display:'{"Name":"{\"text\":\"Клеймор шторма\",\"color\":\"gold\",\"bold\":false}","Lore":["{\"text\":\"Меч • Мечник\",\"color\":\"gray\"}","{\"text\":\"Физ. урон: 7.2\",\"color\":\"red\"}","{\"text\":\"Крит: 14%\",\"color\":\"yellow\"}","{\"text\":\"Вампиризм: 14%\",\"color\":\"dark_red\"}"]}',AttributeModifiers:[{AttributeName:"minecraft:attack_damage",Name:"e2_sword_t3",Amount:7.2,Operation:0,UUID:[I;-1088536607,-1622143871,-1545057853,-1863410224]},{AttributeName:"minecraft:attack_speed",Name:"e2_sword_t3",Amount:-2.40,Operation:0,UUID:[I;781017403,-612505767,-1294542209,-427013802]}]} 1
tellraw @s [{"text":"✔ Создано: Клеймор шторма","color":"green"}]
playsound minecraft:entity.item.pickup master @s ~ ~ ~ 0.7 1.2
