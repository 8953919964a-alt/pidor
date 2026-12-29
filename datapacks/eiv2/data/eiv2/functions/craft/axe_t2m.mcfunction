execute store result score #bits e2_tmp run scoreboard players get @s e2_recipes
scoreboard players set #bit4 e2_tmp 16
scoreboard players operation #bits e2_tmp &= #bit4 e2_tmp
execute unless score #bits e2_tmp matches 16 run tellraw @s [{"text":"Сначала изучи рецепт (предмет с элит/боссов).","color":"red"}]
execute unless score #bits e2_tmp matches 16 run return 0
execute unless entity @s[hasitem={item=minecraft:iron_ingot,components={"minecraft:custom_data":{e2_item:"lake_iron"}}},count=6..}] run tellraw @s [{"text":"Не хватает: Озёрное железо ×6","color":"red"}]
execute unless entity @s[hasitem={item=minecraft:iron_ingot,components={"minecraft:custom_data":{e2_item:"lake_iron"}}},count=6..}] run return 0
execute unless entity @s[hasitem={item=minecraft:glow_berries,components={"minecraft:custom_data":{e2_item:"flower_essence"}}},count=3..}] run tellraw @s [{"text":"Не хватает: Эссенция цветка ×3","color":"red"}]
execute unless entity @s[hasitem={item=minecraft:glow_berries,components={"minecraft:custom_data":{e2_item:"flower_essence"}}},count=3..}] run return 0
execute unless entity @s[hasitem={item=minecraft:emerald,components={"minecraft:custom_data":{e2_item:"living_gold"}}},count=1..}] run tellraw @s [{"text":"Не хватает: Живое злато ×1","color":"red"}]
execute unless entity @s[hasitem={item=minecraft:emerald,components={"minecraft:custom_data":{e2_item:"living_gold"}}},count=1..}] run return 0
clear @s minecraft:iron_ingot 6
clear @s minecraft:glow_berries 3
clear @s minecraft:emerald 1
give @s minecraft:diamond_axe{e2_item:"axe_t2m",e2_tier:2,e2_enh:0,e2_dp:50,e2_dm:35,e2_crit:8,e2_vamp:14,e2_tag:0,e2_par:0,e2_marm:0,e2_res:0,CustomModelData:1008,display:'{"Name":"{\"text\":\"Булава глубин\",\"color\":\"dark_purple\",\"bold\":false}","Lore":["{\"text\":\"Топор • Танк\",\"color\":\"gray\"}","{\"text\":\"Физ. урон: 5\",\"color\":\"red\"}","{\"text\":\"Маг. урон: 3.5\",\"color\":\"light_purple\"}","{\"text\":\"Крит: 8%\",\"color\":\"yellow\"}","{\"text\":\"Вампиризм: 14%\",\"color\":\"dark_red\"}"]}',AttributeModifiers:[{AttributeName:"minecraft:attack_damage",Name:"e2_axe_t2m",Amount:5.0,Operation:0,UUID:[I;1385981339,1246231036,-2107887185,539355529]},{AttributeName:"minecraft:attack_damage",Name:"e2_axe_t2m",Amount:3.5,Operation:0,UUID:[I;1385981339,1246231036,-2107887185,539355529]},{AttributeName:"minecraft:attack_speed",Name:"e2_axe_t2m",Amount:-3.10,Operation:0,UUID:[I;-2765689,147381632,432115426,583240977]}]} 1
tellraw @s [{"text":"✔ Создано: Булава глубин","color":"green"}]
playsound minecraft:entity.item.pickup master @s ~ ~ ~ 0.7 1.2
