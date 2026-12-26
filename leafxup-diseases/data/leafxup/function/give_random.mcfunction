function leafxup:count
execute if score @s ld_count matches 30.. run function leafxup:all_diseases
execute unless score @s ld_count matches 30.. run function leafxup:roll
