execute unless items entity @s container.* minecraft:poppy[custom_data~{e2_item:"bay_flower"}] run tellraw @s [{"text":"Нет предмета для продажи.","color":"red"}]
execute unless items entity @s container.* minecraft:poppy[custom_data~{e2_item:"bay_flower"}] run return 0
clear @s minecraft:poppy 1
scoreboard players add @s e2_money 3
playsound minecraft:entity.experience_orb.pickup master @s ~ ~ ~ 0.6 1.2
