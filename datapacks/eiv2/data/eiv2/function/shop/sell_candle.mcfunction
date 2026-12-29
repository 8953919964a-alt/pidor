execute unless entity @s[hasitem={item=minecraft:candle,components={"minecraft:custom_data":{e2_item:"candle"}}}] run tellraw @s [{"text":"Нет предмета для продажи.","color":"red"}]
execute unless entity @s[hasitem={item=minecraft:candle,components={"minecraft:custom_data":{e2_item:"candle"}}}] run return 0
clear @s minecraft:candle 1
scoreboard players add @s e2_money 35
playsound minecraft:entity.experience_orb.pickup master @s ~ ~ ~ 0.6 1.2
