execute store result score #bits e2_tmp run scoreboard players get @s e2_recipes
scoreboard players set #bit17 e2_tmp 131072
scoreboard players operation #bits e2_tmp &= #bit17 e2_tmp
execute unless score #bits e2_tmp matches 131072 run tellraw @s [{"text":"Сначала изучи рецепт (предмет с элит/боссов).","color":"red"}]
execute unless score #bits e2_tmp matches 131072 run return 0
execute unless entity @s[hasitem={item=minecraft:emerald,nbt={e2_item:"living_gold"},count=2..}] run tellraw @s [{"text":"Не хватает: Живое злато ×2","color":"red"}]
execute unless entity @s[hasitem={item=minecraft:emerald,nbt={e2_item:"living_gold"},count=2..}] run return 0
execute unless entity @s[hasitem={item=minecraft:netherite_ingot,nbt={e2_item:"alloy"},count=1..}] run tellraw @s [{"text":"Не хватает: Штормовой сплав ×1","color":"red"}]
execute unless entity @s[hasitem={item=minecraft:netherite_ingot,nbt={e2_item:"alloy"},count=1..}] run return 0
execute unless entity @s[hasitem={item=minecraft:glow_berries,nbt={e2_item:"flower_essence"},count=2..}] run tellraw @s [{"text":"Не хватает: Эссенция цветка ×2","color":"red"}]
execute unless entity @s[hasitem={item=minecraft:glow_berries,nbt={e2_item:"flower_essence"},count=2..}] run return 0
clear @s minecraft:emerald 2
clear @s minecraft:netherite_ingot 1
clear @s minecraft:glow_berries 2
give @s minecraft:blaze_rod{e2_item:"staff_t3",e2_tier:3,e2_enh:0,e2_dp:0,e2_dm:72,e2_crit:12,e2_vamp:14,e2_tag:0,e2_par:0,e2_marm:0,e2_res:0,CustomModelData:1015,display:'{"Name":"{\"text\":\"Посох архимага шторма\",\"color\":\"gold\",\"bold\":false}","Lore":["{\"text\":\"Посох • Маг\",\"color\":\"gray\"}","{\"text\":\"Маг. урон: 7.2\",\"color\":\"light_purple\"}","{\"text\":\"Крит: 12%\",\"color\":\"yellow\"}","{\"text\":\"Вампиризм: 14%\",\"color\":\"dark_red\"}"]}',AttributeModifiers:[{AttributeName:"generic.attack_damage",Name:"e2_staff_t3",Amount:7.2,Operation:0,UUID:[I;-2126728848,64633038,-1936118639,-282509221]},{AttributeName:"generic.attack_speed",Name:"e2_staff_t3",Amount:-2.40,Operation:0,UUID:[I;-160932012,-1745493056,-514061295,2118778553]}]} 1
tellraw @s [{"text":"✔ Создано: Посох архимага шторма","color":"green"}]
playsound minecraft:entity.item.pickup master @s ~ ~ ~ 0.7 1.2
