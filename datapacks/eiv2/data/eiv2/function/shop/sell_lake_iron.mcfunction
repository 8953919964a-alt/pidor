execute unless entity @s[hasitem={item=minecraft:iron_ingot,components={"minecraft:custom_data":{e2_item:"lake_iron"}}}] run tellraw @s [{"text":"Нет предмета для продажи.","color":"red"}]
execute unless entity @s[hasitem={item=minecraft:iron_ingot,components={"minecraft:custom_data":{e2_item:"lake_iron"}}}] run return 0
clear @s minecraft:iron_ingot 1
scoreboard players add @s e2_money 10
playsound minecraft:entity.experience_orb.pickup master @s ~ ~ ~ 0.6 1.2
