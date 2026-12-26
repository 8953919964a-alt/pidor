execute store result score @s ld_ocd_left run random value 3..6
tellraw @s {"text":"ОКР: прыгни несколько раз! (успей за 15 секунд, иначе будет урон)","color":"gold"}
title @s subtitle {"text":"ОКР: прыгай!","color":"gold"}
playsound minecraft:entity.experience_orb.pickup master @s ~ ~ ~ 1 1
