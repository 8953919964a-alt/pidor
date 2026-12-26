execute store result score #n tmp run clear @s *[custom_data~{mat:"frost"}]
scoreboard players set #p tmp 14
scoreboard players operation #n tmp *= #p tmp
scoreboard players operation #sum tmp += #n tmp
