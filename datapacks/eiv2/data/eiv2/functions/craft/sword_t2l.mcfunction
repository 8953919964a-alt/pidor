execute store result score #bits e2_tmp run scoreboard players get @s e2_recipes
scoreboard players set #bit1 e2_tmp 2
scoreboard players operation #bits e2_tmp &= #bit1 e2_tmp
execute unless score #bits e2_tmp matches 2 run tellraw @s [{"text":"Сначала изучи рецепт (предмет с элит/боссов).","color":"red"}]
execute unless score #bits e2_tmp matches 2 run return 0
execute unless entity @s[hasitem={item=minecraft:iron_ingot,components={"minecraft:custom_data":{e2_item:"lake_iron"}}},count=6..}] run tellraw @s [{"text":"Не хватает: Озёрное железо ×6","color":"red"}]
execute unless entity @s[hasitem={item=minecraft:iron_ingot,components={"minecraft:custom_data":{e2_item:"lake_iron"}}},count=6..}] run return 0
execute unless entity @s[hasitem={item=minecraft:glow_berries,components={"minecraft:custom_data":{e2_item:"flower_essence"}}},count=3..}] run tellraw @s [{"text":"Не хватает: Эссенция цветка ×3","color":"red"}]
execute unless entity @s[hasitem={item=minecraft:glow_berries,components={"minecraft:custom_data":{e2_item:"flower_essence"}}},count=3..}] run return 0
execute unless entity @s[hasitem={item=minecraft:emerald,components={"minecraft:custom_data":{e2_item:"living_gold"}}},count=1..}] run tellraw @s [{"text":"Не хватает: Живое злато ×1","color":"red"}]
execute unless entity @s[hasitem={item=minecraft:emerald,components={"minecraft:custom_data":{e2_item:"living_gold"}}},count=1..}] run return 0
clear @s minecraft:iron_ingot 6
clear @s minecraft:glow_berries 3
clear @s minecraft:emerald 1
give @s minecraft:diamond_sword{e2_item:"sword_t2l",e2_tier:2,e2_enh:0,e2_dp:60,e2_dm:0,e2_crit:22,e2_vamp:4,e2_tag:0,e2_par:0,e2_marm:0,e2_res:0,CustomModelData:1001,display:'{"Name":"{\"text\":\"Катана стража залива\",\"color\":\"blue\",\"bold\":false}","Lore":["{\"text\":\"Меч • Мечник\",\"color\":\"gray\"}","{\"text\":\"Физ. урон: 6\",\"color\":\"red\"}","{\"text\":\"Крит: 22%\",\"color\":\"yellow\"}","{\"text\":\"Вампиризм: 4%\",\"color\":\"dark_red\"}"]}',AttributeModifiers:[{AttributeName:"minecraft:attack_damage",Name:"e2_sword_t2l",Amount:6.0,Operation:0,UUID:[I;-433650601,-2011682371,-2072522323,-1676199777]},{AttributeName:"minecraft:attack_speed",Name:"e2_sword_t2l",Amount:-2.40,Operation:0,UUID:[I;-2146929792,136259846,58411139,231609341]}]} 1
tellraw @s [{"text":"✔ Создано: Катана стража залива","color":"green"}]
playsound minecraft:entity.item.pickup master @s ~ ~ ~ 0.7 1.2
