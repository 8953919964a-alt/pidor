scoreboard players operation #d r2tmp = @s r2kills
execute unless entity @s[tag=r2_kinit] run scoreboard players operation @s r2klast = @s r2kills
execute unless entity @s[tag=r2_kinit] run tag @s add r2_kinit
scoreboard players operation #d r2tmp -= @s r2klast
scoreboard players operation @s r2klast = @s r2kills
execute if score #d r2tmp matches ..0 run return 0
execute if score #d r2tmp matches 21.. run scoreboard players set #d r2tmp 20
scoreboard players set #p r2tmp 40
scoreboard players set #q r2tmp 6
execute if entity @s[tag=r2_zone_2] run scoreboard players set #p r2tmp 55
execute if entity @s[tag=r2_zone_2] run scoreboard players set #q r2tmp 12
execute if entity @s[tag=r2_zone_3] run scoreboard players set #p r2tmp 70
execute if entity @s[tag=r2_zone_3] run scoreboard players set #q r2tmp 20
execute if entity @s[tag=r2_zone_4] run scoreboard players set #p r2tmp 85
execute if entity @s[tag=r2_zone_4] run scoreboard players set #q r2tmp 30
execute if entity @s[tag=r2_zone_5] run scoreboard players set #p r2tmp 110
execute if entity @s[tag=r2_zone_5] run scoreboard players set #q r2tmp 45
scoreboard players operation #a r2tmp = @s need
scoreboard players operation #a r2tmp /= #100 r2c
scoreboard players operation #a r2tmp *= #p r2tmp
scoreboard players operation #a r2tmp /= #100 r2c
scoreboard players operation #a r2tmp *= #d r2tmp
scoreboard players operation @s xp += #a r2tmp
scoreboard players operation #m r2tmp = #q r2tmp
scoreboard players operation #m r2tmp *= #d r2tmp
scoreboard players operation @s money += #m r2tmp
