execute store result score @s ld_ocd_left run random value 1..3
tellraw @s {"text":"ОКР: сломай несколько блоков!","color":"gold"}
title @s subtitle {"text":"ОКР: сломай блоки!","color":"gold"}
playsound minecraft:entity.experience_orb.pickup master @s ~ ~ ~ 1 1
