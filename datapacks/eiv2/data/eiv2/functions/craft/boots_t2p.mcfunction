execute store result score #bits e2_tmp run scoreboard players get @s e2_recipes
scoreboard players set #bit10 e2_tmp 1024
scoreboard players operation #bits e2_tmp &= #bit10 e2_tmp
execute unless score #bits e2_tmp matches 1024 run tellraw @s [{"text":"Сначала изучи рецепт (предмет с элит/боссов).","color":"red"}]
execute unless score #bits e2_tmp matches 1024 run return 0
execute unless entity @s[hasitem={item=minecraft:iron_ingot,nbt={e2_item:"lake_iron"},count=5..}] run tellraw @s [{"text":"Не хватает: Озёрное железо ×5","color":"red"}]
execute unless entity @s[hasitem={item=minecraft:iron_ingot,nbt={e2_item:"lake_iron"},count=5..}] run return 0
execute unless entity @s[hasitem={item=minecraft:glow_berries,nbt={e2_item:"flower_essence"},count=2..}] run tellraw @s [{"text":"Не хватает: Эссенция цветка ×2","color":"red"}]
execute unless entity @s[hasitem={item=minecraft:glow_berries,nbt={e2_item:"flower_essence"},count=2..}] run return 0
execute unless entity @s[hasitem={item=minecraft:emerald,nbt={e2_item:"living_gold"},count=1..}] run tellraw @s [{"text":"Не хватает: Живое злато ×1","color":"red"}]
execute unless entity @s[hasitem={item=minecraft:emerald,nbt={e2_item:"living_gold"},count=1..}] run return 0
clear @s minecraft:iron_ingot 5
clear @s minecraft:glow_berries 2
clear @s minecraft:emerald 1
give @s minecraft:iron_boots{e2_item:"boots_t2p",e2_tier:2,e2_enh:0,e2_dp:0,e2_dm:0,e2_crit:0,e2_vamp:0,e2_tag:0,e2_par:2,e2_marm:2,e2_res:1,CustomModelData:1024,display:'{"Name":"{\"text\":\"Морские сапоги\",\"color\":\"blue\",\"bold\":false}","Lore":["{\"text\":\"Броня\",\"color\":\"gray\"}","{\"text\":\"Физ. броня: +2\",\"color\":\"white\"}","{\"text\":\"Маг. броня: +2\",\"color\":\"blue\"}","{\"text\":\"Сопротивление: +1\",\"color\":\"gray\"}","{\"text\":\"Здоровье: +3\",\"color\":\"green\"}"]}',AttributeModifiers:[{AttributeName:"generic.armor",Name:"e2_boots_t2p",Amount:2,Operation:0,UUID:[I;-116762797,2080186904,753552227,-1454439884]},{AttributeName:"generic.max_health",Name:"e2_boots_t2p",Amount:3,Operation:0,UUID:[I;1451390948,997884958,956116398,-2032233770]}]} 1
tellraw @s [{"text":"✔ Создано: Морские сапоги","color":"green"}]
playsound minecraft:entity.item.pickup master @s ~ ~ ~ 0.7 1.2
