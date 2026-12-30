execute unless items entity @s container.* minecraft:raw_iron[custom_data~{e2_item:"lake_ore"}] run tellraw @s [{"text":"Нет предмета для продажи.","color":"red"}]
execute unless items entity @s container.* minecraft:raw_iron[custom_data~{e2_item:"lake_ore"}] run return 0
clear @s minecraft:raw_iron 1
scoreboard players add @s e2_money 4
playsound minecraft:entity.experience_orb.pickup master @s ~ ~ ~ 0.6 1.2
