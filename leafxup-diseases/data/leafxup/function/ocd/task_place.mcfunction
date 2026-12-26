execute store result score @s ld_ocd_left run random value 3..7
tellraw @s {"text":"ОКР: поставь несколько блоков!","color":"gold"}
title @s subtitle {"text":"ОКР: ставь блоки!","color":"gold"}
playsound minecraft:entity.experience_orb.pickup master @s ~ ~ ~ 1 1
