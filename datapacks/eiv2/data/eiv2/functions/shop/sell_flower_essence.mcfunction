execute unless entity @s[hasitem={item=minecraft:glow_berries,components={"minecraft:custom_data":{e2_item:"flower_essence"}}}] run tellraw @s [{"text":"Нет предмета для продажи.","color":"red"}]
execute unless entity @s[hasitem={item=minecraft:glow_berries,components={"minecraft:custom_data":{e2_item:"flower_essence"}}}] run return 0
clear @s minecraft:glow_berries 1
scoreboard players add @s e2_money 9
playsound minecraft:entity.experience_orb.pickup master @s ~ ~ ~ 0.6 1.2
