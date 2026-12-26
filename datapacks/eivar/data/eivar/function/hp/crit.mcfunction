data modify storage eivar:tmp c set value "gold"
scoreboard players operation @s cur -= #d tmp
scoreboard players operation #d tmp += #d tmp
particle minecraft:crit ~ ~1.2 ~ 0.4 0.4 0.4 0.3 25
playsound minecraft:entity.player.attack.crit player @a ~ ~ ~ 1 1
