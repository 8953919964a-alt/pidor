execute store result score #bits e2_tmp run scoreboard players get @s e2_recipes
scoreboard players set #bit22 e2_tmp 4194304
scoreboard players operation #bits e2_tmp &= #bit22 e2_tmp
execute unless score #bits e2_tmp matches 4194304 run tellraw @s [{"text":"Сначала изучи рецепт (предмет с элит/боссов).","color":"red"}]
execute unless score #bits e2_tmp matches 4194304 run return 0
execute unless entity @s[hasitem={item=minecraft:netherite_axe,components={"minecraft:custom_data":{e2_item:"axe_leg"}}},count=1..}] run tellraw @s [{"text":"Не хватает: Фрагр Глубины ×1","color":"red"}]
execute unless entity @s[hasitem={item=minecraft:netherite_axe,components={"minecraft:custom_data":{e2_item:"axe_leg"}}},count=1..}] run return 0
execute unless entity @s[hasitem={item=minecraft:echo_shard,components={"minecraft:custom_data":{e2_item:"essence_fallen"}}},count=2..}] run tellraw @s [{"text":"Не хватает: Эссенция падшего ×2","color":"red"}]
execute unless entity @s[hasitem={item=minecraft:echo_shard,components={"minecraft:custom_data":{e2_item:"essence_fallen"}}},count=2..}] run return 0
execute unless entity @s[hasitem={item=minecraft:emerald,components={"minecraft:custom_data":{e2_item:"living_gold"}}},count=3..}] run tellraw @s [{"text":"Не хватает: Живое злато ×3","color":"red"}]
execute unless entity @s[hasitem={item=minecraft:emerald,components={"minecraft:custom_data":{e2_item:"living_gold"}}},count=3..}] run return 0
clear @s minecraft:netherite_axe 1
clear @s minecraft:echo_shard 2
clear @s minecraft:emerald 3
give @s minecraft:netherite_axe{e2_item:"axe_art",e2_tier:5,e2_enh:0,e2_dp:96,e2_dm:0,e2_crit:18,e2_vamp:20,e2_tag:0,e2_par:0,e2_marm:0,e2_res:0,CustomModelData:1011,display:'{"Name":"{\"text\":\"Жатва Бездны\",\"color\":\"light_purple\",\"bold\":true}","Lore":["{\"text\":\"Топор • Танк\",\"color\":\"gray\"}","{\"text\":\"Физ. урон: 9.6\",\"color\":\"red\"}","{\"text\":\"Крит: 18%\",\"color\":\"yellow\"}","{\"text\":\"Вампиризм: 20%\",\"color\":\"dark_red\"}"]}',AttributeModifiers:[{AttributeName:"minecraft:attack_damage",Name:"e2_axe_art",Amount:9.6,Operation:0,UUID:[I;-1840696862,750740184,253590131,1502038347]},{AttributeName:"minecraft:attack_speed",Name:"e2_axe_art",Amount:-3.00,Operation:0,UUID:[I;1074826523,-1467244737,1215716468,-817910095]}]} 1
tellraw @s [{"text":"✔ Создано: Жатва Бездны","color":"green"}]
playsound minecraft:entity.item.pickup master @s ~ ~ ~ 0.7 1.2
