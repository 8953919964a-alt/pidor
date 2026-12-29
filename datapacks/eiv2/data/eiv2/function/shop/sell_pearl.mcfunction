execute unless entity @s[hasitem={item=minecraft:ender_pearl,components={"minecraft:custom_data":{e2_item:"pearl"}}}] run tellraw @s [{"text":"Нет предмета для продажи.","color":"red"}]
execute unless entity @s[hasitem={item=minecraft:ender_pearl,components={"minecraft:custom_data":{e2_item:"pearl"}}}] run return 0
clear @s minecraft:ender_pearl 1
scoreboard players add @s e2_money 40
playsound minecraft:entity.experience_orb.pickup master @s ~ ~ ~ 0.6 1.2
