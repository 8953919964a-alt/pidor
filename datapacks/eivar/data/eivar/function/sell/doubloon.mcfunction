execute store result score #n tmp run clear @s *[custom_data~{mat:"doubloon"}]
scoreboard players set #p tmp 9
scoreboard players operation #n tmp *= #p tmp
scoreboard players operation #sum tmp += #n tmp
