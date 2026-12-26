attribute @s minecraft:max_health modifier remove leafxup:cancer_1
attribute @s minecraft:max_health modifier remove leafxup:cancer_2
attribute @s minecraft:max_health modifier remove leafxup:cancer_3
attribute @s minecraft:max_health modifier remove leafxup:cancer_4
attribute @s minecraft:max_health modifier remove leafxup:cancer_5
attribute @s minecraft:max_health modifier remove leafxup:cancer_6
attribute @s minecraft:max_health modifier remove leafxup:cancer_7
attribute @s minecraft:max_health modifier remove leafxup:cancer_8
attribute @s minecraft:max_health modifier remove leafxup:cancer_9
attribute @s minecraft:max_health modifier remove leafxup:cancer_10
execute if score @s ld_cancer_stage matches 1 run attribute @s minecraft:max_health modifier add leafxup:cancer_1 -1 add_value
execute if score @s ld_cancer_stage matches 2 run attribute @s minecraft:max_health modifier add leafxup:cancer_2 -2 add_value
execute if score @s ld_cancer_stage matches 3 run attribute @s minecraft:max_health modifier add leafxup:cancer_3 -3 add_value
execute if score @s ld_cancer_stage matches 4 run attribute @s minecraft:max_health modifier add leafxup:cancer_4 -4 add_value
execute if score @s ld_cancer_stage matches 5 run attribute @s minecraft:max_health modifier add leafxup:cancer_5 -5 add_value
execute if score @s ld_cancer_stage matches 6 run attribute @s minecraft:max_health modifier add leafxup:cancer_6 -6 add_value
execute if score @s ld_cancer_stage matches 7 run attribute @s minecraft:max_health modifier add leafxup:cancer_7 -7 add_value
execute if score @s ld_cancer_stage matches 8 run attribute @s minecraft:max_health modifier add leafxup:cancer_8 -8 add_value
execute if score @s ld_cancer_stage matches 9 run attribute @s minecraft:max_health modifier add leafxup:cancer_9 -9 add_value
execute if score @s ld_cancer_stage matches 10 run attribute @s minecraft:max_health modifier add leafxup:cancer_10 -10 add_value
tellraw @s {"text":"Рак прогрессирует: максимальное здоровье уменьшилось.","color":"dark_red"}
