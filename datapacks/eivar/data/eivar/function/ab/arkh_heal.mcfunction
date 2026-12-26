title @a[distance=..30] actionbar {"text":"✚ Босс восстанавливает силы! Дави уроном","color":"red","italic":false,"bold":true}
execute as @e[tag=b_arkh,limit=1] run function eivar:ab/heal_small
particle minecraft:heart ~ ~2 ~ 1 1 1 0 20 force
