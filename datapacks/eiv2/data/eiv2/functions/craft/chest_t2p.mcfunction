execute store result score #bits e2_tmp run scoreboard players get @s e2_recipes
scoreboard players set #bit8 e2_tmp 256
scoreboard players operation #bits e2_tmp &= #bit8 e2_tmp
execute unless score #bits e2_tmp matches 256 run tellraw @s [{"text":"Сначала изучи рецепт (предмет с элит/боссов).","color":"red"}]
execute unless score #bits e2_tmp matches 256 run return 0
execute unless entity @s[hasitem={item=minecraft:iron_ingot,nbt={e2_item:"lake_iron"},count=6..}] run tellraw @s [{"text":"Не хватает: Озёрное железо ×6","color":"red"}]
execute unless entity @s[hasitem={item=minecraft:iron_ingot,nbt={e2_item:"lake_iron"},count=6..}] run return 0
execute unless entity @s[hasitem={item=minecraft:glow_berries,nbt={e2_item:"flower_essence"},count=3..}] run tellraw @s [{"text":"Не хватает: Эссенция цветка ×3","color":"red"}]
execute unless entity @s[hasitem={item=minecraft:glow_berries,nbt={e2_item:"flower_essence"},count=3..}] run return 0
execute unless entity @s[hasitem={item=minecraft:emerald,nbt={e2_item:"living_gold"},count=2..}] run tellraw @s [{"text":"Не хватает: Живое злато ×2","color":"red"}]
execute unless entity @s[hasitem={item=minecraft:emerald,nbt={e2_item:"living_gold"},count=2..}] run return 0
clear @s minecraft:iron_ingot 6
clear @s minecraft:glow_berries 3
clear @s minecraft:emerald 2
give @s minecraft:iron_chestplate{e2_item:"chest_t2p",e2_tier:2,e2_enh:0,e2_dp:0,e2_dm:0,e2_crit:0,e2_vamp:0,e2_tag:0,e2_par:8,e2_marm:1,e2_res:2,CustomModelData:1022,display:'{"Name":"{\"text\":\"Морская кираса\",\"color\":\"blue\",\"bold\":false}","Lore":["{\"text\":\"Броня\",\"color\":\"gray\"}","{\"text\":\"Физ. броня: +8\",\"color\":\"white\"}","{\"text\":\"Маг. броня: +1\",\"color\":\"blue\"}","{\"text\":\"Сопротивление: +2\",\"color\":\"gray\"}","{\"text\":\"Здоровье: +8\",\"color\":\"green\"}"]}',AttributeModifiers:[{AttributeName:"generic.armor",Name:"e2_chest_t2p",Amount:8,Operation:0,UUID:[I;-697941215,-122618590,-1111823741,421694177]},{AttributeName:"generic.max_health",Name:"e2_chest_t2p",Amount:8,Operation:0,UUID:[I;-1382326650,581713906,-1125873045,-1103781958]}]} 1
tellraw @s [{"text":"✔ Создано: Морская кираса","color":"green"}]
playsound minecraft:entity.item.pickup master @s ~ ~ ~ 0.7 1.2
