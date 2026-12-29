execute store result score #bits e2_tmp run scoreboard players get @s e2_recipes
scoreboard players set #bit16 e2_tmp 65536
scoreboard players operation #bits e2_tmp &= #bit16 e2_tmp
execute unless score #bits e2_tmp matches 65536 run tellraw @s [{"text":"Сначала изучи рецепт (предмет с элит/боссов).","color":"red"}]
execute unless score #bits e2_tmp matches 65536 run return 0
execute unless entity @s[hasitem={item=minecraft:emerald,components={"minecraft:custom_data":{e2_item:"living_gold"}}},count=2..}] run tellraw @s [{"text":"Не хватает: Живое злато ×2","color":"red"}]
execute unless entity @s[hasitem={item=minecraft:emerald,components={"minecraft:custom_data":{e2_item:"living_gold"}}},count=2..}] run return 0
execute unless entity @s[hasitem={item=minecraft:netherite_ingot,components={"minecraft:custom_data":{e2_item:"alloy"}}},count=1..}] run tellraw @s [{"text":"Не хватает: Штормовой сплав ×1","color":"red"}]
execute unless entity @s[hasitem={item=minecraft:netherite_ingot,components={"minecraft:custom_data":{e2_item:"alloy"}}},count=1..}] run return 0
execute unless entity @s[hasitem={item=minecraft:glow_berries,components={"minecraft:custom_data":{e2_item:"flower_essence"}}},count=2..}] run tellraw @s [{"text":"Не хватает: Эссенция цветка ×2","color":"red"}]
execute unless entity @s[hasitem={item=minecraft:glow_berries,components={"minecraft:custom_data":{e2_item:"flower_essence"}}},count=2..}] run return 0
clear @s minecraft:emerald 2
clear @s minecraft:netherite_ingot 1
clear @s minecraft:glow_berries 2
give @s minecraft:netherite_axe[minecraft:custom_data={"e2_item":"axe_t3","e2_tier":3,"e2_enh":0,"e2_dp":82,"e2_dm":0,"e2_crit":10,"e2_vamp":18,"e2_tag":0,"e2_par":0,"e2_marm":0,"e2_res":0},minecraft:custom_model_data={"floats":[1009.0f]},minecraft:custom_name={"text":"Секира шторма","color":"gold","italic":false},minecraft:lore=[{"text":"Топор • Танк","color":"gray","italic":false},{"text":"Физ. урон: 8.2","color":"red","italic":false},{"text":"Крит: 10%","color":"yellow","italic":false},{"text":"Вампиризм: 18%","color":"dark_red","italic":false}]] 1
tellraw @s [{"text":"✔ Создано: Секира шторма","color":"green"}]
playsound minecraft:entity.item.pickup master @s ~ ~ ~ 0.7 1.2
