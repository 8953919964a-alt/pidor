scoreboard players set #enr_mage e2_state 1
attribute @s minecraft:attack_damage base set 5
attribute @s minecraft:movement_speed base set 0.34
tellraw @a[distance=..30] [{"text":"Хранитель в ярости!","color":"red"}]
