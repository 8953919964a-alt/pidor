scoreboard players set #t tmp 1
execute if items entity @s hotbar.* *[custom_data~{tier:2}] run scoreboard players set #t tmp 2
execute if items entity @s inventory.* *[custom_data~{tier:2}] run scoreboard players set #t tmp 2
execute if items entity @s hotbar.* *[custom_data~{tier:3}] run scoreboard players set #t tmp 3
execute if items entity @s inventory.* *[custom_data~{tier:3}] run scoreboard players set #t tmp 3
execute if items entity @s hotbar.* *[custom_data~{tier:4}] run scoreboard players set #t tmp 4
execute if items entity @s inventory.* *[custom_data~{tier:4}] run scoreboard players set #t tmp 4
execute if items entity @s hotbar.* *[custom_data~{tier:5}] run scoreboard players set #t tmp 5
execute if items entity @s inventory.* *[custom_data~{tier:5}] run scoreboard players set #t tmp 5
execute if score #t tmp matches 1 run function eivar:skill/meteor_hit/1
execute if score #t tmp matches 2 run function eivar:skill/meteor_hit/2
execute if score #t tmp matches 3 run function eivar:skill/meteor_hit/3
execute if score #t tmp matches 4 run function eivar:skill/meteor_hit/4
execute if score #t tmp matches 5 run function eivar:skill/meteor_hit/5
