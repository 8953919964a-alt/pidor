execute store result score #bits e2_tmp run scoreboard players get @s e2_recipes
scoreboard players set #bit22 e2_tmp 4194304
scoreboard players operation #bits e2_tmp &= #bit22 e2_tmp
execute unless score #bits e2_tmp matches 4194304 run tellraw @s [{"text":"Сначала изучи рецепт (предмет с элит/боссов).","color":"red"}]
execute unless score #bits e2_tmp matches 4194304 run return 0
execute unless entity @s[hasitem={item=minecraft:netherite_sword,components={"minecraft:custom_data":{e2_item:"sword_leg"}}},count=1..}] run tellraw @s [{"text":"Не хватает: Парацесис Залива ×1","color":"red"}]
execute unless entity @s[hasitem={item=minecraft:netherite_sword,components={"minecraft:custom_data":{e2_item:"sword_leg"}}},count=1..}] run return 0
execute unless entity @s[hasitem={item=minecraft:echo_shard,components={"minecraft:custom_data":{e2_item:"essence_fallen"}}},count=2..}] run tellraw @s [{"text":"Не хватает: Эссенция падшего ×2","color":"red"}]
execute unless entity @s[hasitem={item=minecraft:echo_shard,components={"minecraft:custom_data":{e2_item:"essence_fallen"}}},count=2..}] run return 0
execute unless entity @s[hasitem={item=minecraft:emerald,components={"minecraft:custom_data":{e2_item:"living_gold"}}},count=3..}] run tellraw @s [{"text":"Не хватает: Живое злато ×3","color":"red"}]
execute unless entity @s[hasitem={item=minecraft:emerald,components={"minecraft:custom_data":{e2_item:"living_gold"}}},count=3..}] run return 0
clear @s minecraft:netherite_sword 1
clear @s minecraft:echo_shard 2
clear @s minecraft:emerald 3
give @s minecraft:netherite_sword{e2_item:"sword_art",e2_tier:5,e2_enh:0,e2_dp:86,e2_dm:0,e2_crit:26,e2_vamp:18,e2_tag:0,e2_par:0,e2_marm:0,e2_res:0,CustomModelData:1005,display:'{"Name":"{\"text\":\"Кисть Падшего\",\"color\":\"light_purple\",\"bold\":true}","Lore":["{\"text\":\"Меч • Мечник\",\"color\":\"gray\"}","{\"text\":\"Физ. урон: 8.6\",\"color\":\"red\"}","{\"text\":\"Крит: 26%\",\"color\":\"yellow\"}","{\"text\":\"Вампиризм: 18%\",\"color\":\"dark_red\"}"]}',AttributeModifiers:[{AttributeName:"minecraft:attack_damage",Name:"e2_sword_art",Amount:8.6,Operation:0,UUID:[I;1086369703,804584890,401917599,-938125168]},{AttributeName:"minecraft:attack_speed",Name:"e2_sword_art",Amount:-2.40,Operation:0,UUID:[I;1769241136,-1691371250,751913523,-1138985316]}]} 1
tellraw @s [{"text":"✔ Создано: Кисть Падшего","color":"green"}]
playsound minecraft:entity.item.pickup master @s ~ ~ ~ 0.7 1.2
