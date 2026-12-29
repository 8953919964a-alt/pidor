execute store result score #bits e2_tmp run scoreboard players get @s e2_recipes
scoreboard players set #bit9 e2_tmp 512
scoreboard players operation #bits e2_tmp &= #bit9 e2_tmp
execute unless score #bits e2_tmp matches 512 run tellraw @s [{"text":"Сначала изучи рецепт (предмет с элит/боссов).","color":"red"}]
execute unless score #bits e2_tmp matches 512 run return 0
execute unless entity @s[hasitem={item=minecraft:iron_ingot,components={"minecraft:custom_data":{e2_item:"lake_iron"}}},count=5..}] run tellraw @s [{"text":"Не хватает: Озёрное железо ×5","color":"red"}]
execute unless entity @s[hasitem={item=minecraft:iron_ingot,components={"minecraft:custom_data":{e2_item:"lake_iron"}}},count=5..}] run return 0
execute unless entity @s[hasitem={item=minecraft:glow_berries,components={"minecraft:custom_data":{e2_item:"flower_essence"}}},count=2..}] run tellraw @s [{"text":"Не хватает: Эссенция цветка ×2","color":"red"}]
execute unless entity @s[hasitem={item=minecraft:glow_berries,components={"minecraft:custom_data":{e2_item:"flower_essence"}}},count=2..}] run return 0
execute unless entity @s[hasitem={item=minecraft:emerald,components={"minecraft:custom_data":{e2_item:"living_gold"}}},count=1..}] run tellraw @s [{"text":"Не хватает: Живое злато ×1","color":"red"}]
execute unless entity @s[hasitem={item=minecraft:emerald,components={"minecraft:custom_data":{e2_item:"living_gold"}}},count=1..}] run return 0
clear @s minecraft:iron_ingot 5
clear @s minecraft:glow_berries 2
clear @s minecraft:emerald 1
give @s minecraft:iron_leggings{e2_item:"legs_t2p",e2_tier:2,e2_enh:0,e2_dp:0,e2_dm:0,e2_crit:0,e2_vamp:0,e2_tag:0,e2_par:6,e2_marm:1,e2_res:1,CustomModelData:1023,display:'{"Name":"{\"text\":\"Морские поножи\",\"color\":\"blue\",\"bold\":false}","Lore":["{\"text\":\"Броня\",\"color\":\"gray\"}","{\"text\":\"Физ. броня: +6\",\"color\":\"white\"}","{\"text\":\"Маг. броня: +1\",\"color\":\"blue\"}","{\"text\":\"Сопротивление: +1\",\"color\":\"gray\"}","{\"text\":\"Здоровье: +6\",\"color\":\"green\"}"]}',AttributeModifiers:[{AttributeName:"minecraft:armor",Name:"e2_legs_t2p",Amount:6,Operation:0,UUID:[I;-979124902,-1112887286,-475421382,236498162]},{AttributeName:"minecraft:max_health",Name:"e2_legs_t2p",Amount:6,Operation:0,UUID:[I;-426252807,-1983698743,-1479755178,1732233923]}]} 1
tellraw @s [{"text":"✔ Создано: Морские поножи","color":"green"}]
playsound minecraft:entity.item.pickup master @s ~ ~ ~ 0.7 1.2
